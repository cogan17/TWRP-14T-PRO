// vbtool puts the TWRP/OrangeFox recovery into the vendor_boot a rothko already has. Everything Android
// boots with (modules, first_stage_ramdisk, dtb, command line) comes from the phone's own image; only the
// recovery fragment comes from ours. Input is never modified: the result goes to a new file, is read back
// and compared before the tool reports success.
//
//	vbtool info <vendor_boot>                     prints "STOK <version>" or "RECOVERY <version>"
//	vbtool swap <phone> <recovery> <out>          phone and recovery may be partitions
package main

import (
	"bytes"
	"crypto/sha256"
	"encoding/binary"
	"errors"
	"fmt"
	"io"
	"os"
	"regexp"
	"strings"

	"github.com/klauspost/compress/zstd"
)

const (
	hdrSize   = 2128 // vendor_boot header v4
	entrySize = 108
	partSize  = 64 << 20
	footerLen = 64
	maxRaw    = 512 << 20 // refuse to unpack more than this
	lz4Magic  = 0x184C2102
	zstdMagic = 0xFD2FB528
)

var le, be = binary.LittleEndian, binary.BigEndian

type frag struct {
	typ   uint32
	name  string
	entry []byte // the table entry as found
	data  []byte // still compressed
}

type image struct {
	raw       []byte // the whole partition
	hdr       []byte
	page      int
	dtb, conf []byte
	frags     []frag
	end       int // end of the vendor_boot content
}

func pad(n, page int) int { return (n + page - 1) / page * page }

func parse(d []byte) (*image, error) {
	if len(d) != partSize {
		return nil, fmt.Errorf("ukuran %d byte, seharusnya %d", len(d), partSize)
	}
	if string(d[:8]) != "VNDRBOOT" {
		return nil, errors.New("bukan vendor_boot")
	}
	u := func(o int) int { return int(le.Uint32(d[o:])) }
	im := &image{raw: d, page: u(12)}
	if u(8) != 4 || im.page != 4096 || u(2096) != hdrSize || u(2120) != entrySize {
		return nil, fmt.Errorf("susunan vendor_boot tidak dikenal (header v%d)", u(8))
	}
	ram, dtb, tab, num, conf := u(24), u(2100), u(2112), u(2116), u(2124)
	for _, n := range []int{ram, dtb, tab, conf} {
		if n > partSize {
			return nil, errors.New("header vendor_boot rusak")
		}
	}
	if num < 1 || num > 8 || tab != num*entrySize {
		return nil, errors.New("tabel ramdisk rusak")
	}
	r := pad(hdrSize, im.page)
	b := r + pad(ram, im.page)
	t := b + pad(dtb, im.page)
	c := t + pad(tab, im.page)
	im.end = c + pad(conf, im.page)
	if im.end > partSize-footerLen {
		return nil, errors.New("isi melebihi partisi")
	}
	im.hdr, im.dtb, im.conf = d[:hdrSize], d[b:b+dtb], d[c:c+conf]
	next := 0
	for i := 0; i < num; i++ {
		e := d[t+i*entrySize : t+(i+1)*entrySize]
		size, off := int(le.Uint32(e)), int(le.Uint32(e[4:]))
		if off != next || size < 4 || off+size > ram {
			return nil, errors.New("tabel ramdisk rusak")
		}
		next = off + size
		im.frags = append(im.frags, frag{le.Uint32(e[8:]), string(bytes.TrimRight(e[12:44], "\x00")), e, d[r+off : r+off+size]})
	}
	if next != ram {
		return nil, errors.New("tabel ramdisk rusak")
	}
	// same layout as stock: fragment 1 = platform, fragment 2 = recovery
	if num != 2 || im.frags[0].typ != 1 || im.frags[0].name != "" || im.frags[1].typ != 2 || im.frags[1].name != "recovery" {
		return nil, errors.New("bukan susunan dua bagian seperti stok")
	}
	return im, nil
}

// ---- compression ----

func unlz4Block(dst, src []byte, limit int) ([]byte, error) {
	bad := errors.New("data lz4 rusak")
	start := len(dst)
	more := func(n, i int) (int, int, error) {
		if n != 15 {
			return n, i, nil
		}
		for {
			if i >= len(src) {
				return 0, 0, bad
			}
			b := src[i]
			i++
			n += int(b)
			if b != 255 {
				return n, i, nil
			}
		}
	}
	var err error
	for i := 0; i < len(src); {
		tok := src[i]
		var n int
		if n, i, err = more(int(tok>>4), i+1); err != nil {
			return nil, err
		}
		if i+n > len(src) || len(dst)-start+n > limit {
			return nil, bad
		}
		dst = append(dst, src[i:i+n]...)
		if i += n; i == len(src) {
			return dst, nil
		}
		if i+2 > len(src) {
			return nil, bad
		}
		off := int(le.Uint16(src[i:]))
		if n, i, err = more(int(tok&15), i+2); err != nil {
			return nil, err
		}
		n += 4
		if off == 0 || off > len(dst)-start || len(dst)-start+n > limit {
			return nil, bad
		}
		for ; n > 0; n-- {
			dst = append(dst, dst[len(dst)-off])
		}
	}
	return nil, bad // a block always ends with literals
}

func unpack(d []byte) ([]byte, error) {
	switch le.Uint32(d) {
	case lz4Magic: // legacy frame, as the kernel expects
		out := make([]byte, 0, 96<<20)
		var err error
		for d = d[4:]; len(d) > 0; {
			if len(d) < 4 {
				return nil, errors.New("data lz4 terpotong")
			}
			n := int(le.Uint32(d))
			if d = d[4:]; n == lz4Magic {
				continue
			}
			if n == 0 || n > len(d) {
				return nil, errors.New("data lz4 terpotong")
			}
			if out, err = unlz4Block(out, d[:n], 8<<20); err != nil {
				return nil, err
			}
			if d = d[n:]; len(out) > maxRaw {
				return nil, errors.New("ramdisk terlalu besar")
			}
		}
		return out, nil
	case zstdMagic:
		z, err := zstd.NewReader(bytes.NewReader(d), zstd.WithDecoderMaxMemory(maxRaw))
		if err != nil {
			return nil, err
		}
		defer z.Close()
		out, err := io.ReadAll(io.LimitReader(z, maxRaw+1))
		if err == nil && len(out) > maxRaw {
			err = errors.New("ramdisk terlalu besar")
		}
		return out, err
	}
	return nil, fmt.Errorf("kompresi ramdisk tidak dikenal (%x)", d[:4])
}

func pack(d []byte) ([]byte, error) {
	w, err := zstd.NewWriter(nil, zstd.WithEncoderLevel(zstd.SpeedBestCompression), zstd.WithEncoderCRC(true))
	if err != nil {
		return nil, err
	}
	defer w.Close()
	return w.EncodeAll(d, nil), nil
}

// ---- cpio (newc) ----

type file struct {
	name string
	raw  []byte // header, name and data as found
	data []byte
}

func cpio(d []byte) (files []file, trailer []byte, err error) {
	bad := errors.New("isi ramdisk (cpio) rusak")
	for p := 0; ; {
		if p+110 > len(d) || string(d[p:p+6]) != "070701" {
			return nil, nil, bad
		}
		var f [13]int
		for i := range f {
			for _, c := range d[p+6+8*i : p+14+8*i] {
				v := strings.IndexByte("0123456789abcdef", c|0x20)
				if v < 0 {
					return nil, nil, bad
				}
				f[i] = f[i]<<4 | v
			}
		}
		size, nl := f[6], f[11]
		ds := (p + 110 + nl + 3) &^ 3
		e := (ds + size + 3) &^ 3
		if nl < 1 || ds > len(d) || ds+size > len(d) {
			return nil, nil, bad
		}
		e = min(e, len(d))
		name := string(d[p+110 : p+109+nl])
		if name == "TRAILER!!!" {
			// a second archive after the trailer would be dropped silently: refuse it
			if len(bytes.Trim(d[e:], "\x00")) > 0 {
				return nil, nil, errors.New("ramdisk berisi lebih dari satu arsip")
			}
			return files, d[p:e], nil
		}
		files = append(files, file{name, d[p:e], d[ds : ds+size]})
		p = e
	}
}

func top(name string) string { return strings.SplitN(strings.TrimPrefix(name, "./"), "/", 2)[0] }

// androidPart keeps what a normal boot reads, byte for byte. Stock also ships its own recovery in this
// fragment (programs, init services); left in, it would run next to ours in recovery mode. Our releases
// have always been split the same way (verify-image.yml).
func androidPart(d []byte) ([]byte, []file, error) {
	files, trailer, err := cpio(d)
	if err != nil {
		return nil, nil, err
	}
	var out []byte
	var kept []file
	mods, fstab := 0, false
	for _, f := range files {
		if t := top(f.name); t != "lib" && t != "first_stage_ramdisk" {
			continue
		}
		out = append(out, f.raw...)
		kept = append(kept, f)
		if strings.HasSuffix(f.name, ".ko") {
			mods++
		}
		fstab = fstab || strings.HasPrefix(f.name, "first_stage_ramdisk/fstab.mt")
	}
	if mods < 50 || !fstab {
		return nil, nil, fmt.Errorf("bagian Android tidak lengkap (%d modul, fstab %v)", mods, fstab)
	}
	return append(out, trailer...), kept, nil
}

// ours tells a TWRP/OrangeFox recovery fragment from Xiaomi's
func ours(d []byte) (bool, error) {
	files, _, err := cpio(d)
	if err != nil {
		return false, err
	}
	ui, rec := false, false
	for _, f := range files {
		ui = ui || top(f.name) == "twres"
		rec = rec || f.name == "system/bin/recovery"
	}
	return ui && rec, nil
}

// ---- AVB footer ----

type avb struct {
	size  int    // content size the footer covers
	blob  []byte // vbmeta
	desc  int    // offset of the hash descriptor in blob
	salt  []byte
	dig   []byte
	print string
}

func readAVB(d []byte) (*avb, error) {
	bad := errors.New("footer AVB tidak ada atau rusak")
	f := d[len(d)-footerLen:]
	if string(f[:4]) != "AVBf" {
		return nil, bad
	}
	orig, off, n := be.Uint64(f[12:]), be.Uint64(f[20:]), be.Uint64(f[28:])
	if off > partSize || n < 256 || n > 64<<10 || off+n > partSize-footerLen || orig > off {
		return nil, bad
	}
	a := &avb{size: int(orig), blob: d[off : off+n]}
	b := a.blob
	auth, ds, dn := be.Uint64(b[12:]), be.Uint64(b[96:]), be.Uint64(b[104:])
	// algorithm 0 = no signature of its own, so the digest can be refreshed
	if string(b[:4]) != "AVB0" || be.Uint32(b[28:]) != 0 || auth > n || ds > n || dn > n || 256+auth+ds+dn > n {
		return nil, bad
	}
	for p, e := 256+int(auth+ds), 256+int(auth+ds+dn); p < e; {
		if p+16 > e {
			return nil, bad
		}
		tag, l := be.Uint64(b[p:]), be.Uint64(b[p+8:])
		if l > uint64(e-p-16) {
			return nil, bad
		}
		v := b[p+16 : p+16+int(l)]
		switch {
		case tag == 2 && len(v) >= 116: // hash descriptor
			pl, sl, gl := int(be.Uint32(v[40:])), int(be.Uint32(v[44:])), int(be.Uint32(v[48:]))
			if pl > 64 || sl > 64 || gl != 32 || 116+pl+sl+gl > len(v) || a.desc != 0 ||
				string(bytes.TrimRight(v[8:40], "\x00")) != "sha256" || string(v[116:116+pl]) != "vendor_boot" ||
				be.Uint64(v) != orig {
				return nil, bad
			}
			a.desc, a.salt, a.dig = p+16, v[116+pl:116+pl+sl], v[116+pl+sl:116+pl+sl+gl]
		case tag == 0 && len(v) >= 16: // property
			kl, vl := be.Uint64(v), be.Uint64(v[8:])
			if kl > l || vl > l || 16+kl+1+vl > l {
				return nil, bad
			}
			if string(v[16:16+kl]) == "com.android.build.vendor_boot.fingerprint" {
				a.print = string(v[17+kl : 17+kl+vl])
			}
		}
		p += 16 + int(l)
	}
	if a.desc == 0 {
		return nil, bad
	}
	return a, nil
}

func (a *avb) digest(d []byte) []byte {
	h := sha256.New()
	h.Write(a.salt)
	h.Write(d[:a.size])
	return h.Sum(nil)
}

var fpRe = regexp.MustCompile(`mt6989.*/((?:OS|V)[0-9]+(?:\.[0-9]+){2,4}\.[A-Z0-9]+):user/release-keys$`)

// hyperos reads the version out of a stock fingerprint, as Settings shows it; "" = not Xiaomi's.
// HyperOS 1 builds still carry MIUI numbering there: V816.0.11.0.UNNEUXM is OS1.0.11.0.UNNEUXM.
func hyperos(print string) string {
	m := fpRe.FindStringSubmatch(print)
	if m == nil {
		return ""
	}
	if rest, ok := strings.CutPrefix(m[1], "V816."); ok {
		return "OS1." + rest
	}
	if strings.HasPrefix(m[1], "V") {
		return ""
	}
	return m[1]
}

// inspect: kind is STOK (untouched Xiaomi image) or RECOVERY (TWRP/OrangeFox in the stock layout).
// Anything else is an error: we only build on something we understand.
func inspect(im *image) (kind, version string, err error) {
	a, err := readAVB(im.raw)
	if err != nil {
		return "", "", err
	}
	if a.size > im.end || a.size < im.end-im.page {
		return "", "", errors.New("footer AVB tidak cocok dengan isi")
	}
	if !bytes.Equal(a.digest(im.raw), a.dig) {
		return "", "", errors.New("isi vendor_boot tidak sama dengan hash-nya (rusak atau diubah alat lain)")
	}
	if version = hyperos(a.print); version == "" {
		version = "tidak-diketahui"
	}
	rec, err := unpack(im.frags[1].data)
	if err != nil {
		return "", "", err
	}
	mine, err := ours(rec)
	switch {
	case err != nil:
		return "", "", err
	case mine:
		return "RECOVERY", version, nil
	case version == "tidak-diketahui":
		return "", "", fmt.Errorf("bukan vendor_boot HyperOS stok (%q)", a.print)
	}
	return "STOK", version, nil
}

// swap returns phone's image with the recovery fragment of rec
func swap(phone, rec *image) ([]byte, error) {
	raw, err := unpack(phone.frags[0].data)
	if err != nil {
		return nil, err
	}
	android, kept, err := androidPart(raw)
	if err != nil {
		return nil, err
	}
	first := phone.frags[0].data
	if !bytes.Equal(android, raw) || le.Uint32(first) != zstdMagic {
		if first, err = pack(android); err != nil {
			return nil, err
		}
	}
	second := rec.frags[1].data
	if le.Uint32(second) != zstdMagic {
		return nil, errors.New("bagian recovery bukan zstd")
	}

	out := make([]byte, 0, partSize)
	add := func(b []byte) { out = append(append(out, b...), make([]byte, pad(len(b), 4096)-len(b))...) }
	hdr := bytes.Clone(phone.hdr)
	le.PutUint32(hdr[24:], uint32(len(first)+len(second)))
	add(hdr)
	add(append(bytes.Clone(first), second...))
	add(phone.dtb)
	tab := append(bytes.Clone(phone.frags[0].entry), phone.frags[1].entry...)
	le.PutUint32(tab, uint32(len(first)))
	le.PutUint32(tab[entrySize:], uint32(len(second)))
	le.PutUint32(tab[entrySize+4:], uint32(len(first)))
	add(tab)
	add(phone.conf)

	a, err := readAVB(phone.raw)
	if err != nil {
		return nil, err
	}
	end := len(out)
	if end+pad(len(a.blob), 4096)+4096 > partSize {
		return nil, fmt.Errorf("hasil %d byte tidak muat di partisi", end)
	}
	a.size = end
	dig := a.digest(out)
	off := a.desc + 116 + len("vendor_boot") + len(a.salt)
	blob := bytes.Clone(a.blob)
	be.PutUint64(blob[a.desc:], uint64(end))
	copy(blob[off:], dig)
	foot := bytes.Clone(phone.raw[partSize-footerLen:])
	be.PutUint64(foot[12:], uint64(end))
	be.PutUint64(foot[20:], uint64(end))
	out = append(out, blob...)
	out = append(out, make([]byte, partSize-footerLen-len(out))...)
	out = append(out, foot...)
	return out, check(out, phone, rec, kept)
}

// check reads the result back from scratch and compares it with both sources
func check(out []byte, phone, rec *image, kept []file) error {
	im, err := parse(out)
	if err != nil {
		return err
	}
	if kind, _, err := inspect(im); err != nil || kind != "RECOVERY" {
		return fmt.Errorf("hasil gagal diperiksa (%s, %v)", kind, err)
	}
	h := bytes.Clone(im.hdr)
	copy(h[24:28], phone.hdr[24:28])
	if !bytes.Equal(h, phone.hdr) || !bytes.Equal(im.dtb, phone.dtb) || !bytes.Equal(im.conf, phone.conf) {
		return errors.New("header/dtb hasil berbeda dari HP")
	}
	if !bytes.Equal(im.frags[1].data, rec.frags[1].data) {
		return errors.New("bagian recovery hasil berbeda")
	}
	raw, err := unpack(im.frags[0].data)
	if err != nil {
		return err
	}
	files, _, err := cpio(raw)
	if err != nil {
		return err
	}
	if len(files) != len(kept) {
		return errors.New("jumlah file bagian Android berbeda")
	}
	for i := range files {
		if !bytes.Equal(files[i].raw, kept[i].raw) {
			return fmt.Errorf("%s berbeda dari HP", files[i].name)
		}
	}
	return nil
}

func load(path string) (*image, error) {
	f, err := os.Open(path)
	if err != nil {
		return nil, err
	}
	defer f.Close()
	d, err := io.ReadAll(io.LimitReader(f, partSize+1))
	if err != nil {
		return nil, err
	}
	im, err := parse(d)
	if err != nil {
		return nil, fmt.Errorf("%s: %w", path, err)
	}
	return im, nil
}

func run(args []string) (string, error) {
	switch {
	case len(args) == 2 && args[0] == "info":
		im, err := load(args[1])
		if err != nil {
			return "", err
		}
		k, v, err := inspect(im)
		return k + " " + v, err
	case len(args) == 4 && args[0] == "swap":
		phone, err := load(args[1])
		if err != nil {
			return "", err
		}
		if _, _, err = inspect(phone); err != nil {
			return "", err
		}
		rec, err := load(args[2])
		if err != nil {
			return "", err
		}
		if k, _, err := inspect(rec); err != nil || k != "RECOVERY" {
			return "", fmt.Errorf("sumber recovery bukan TWRP/OrangeFox (%s, %v)", k, err)
		}
		out, err := swap(phone, rec)
		if err != nil {
			return "", err
		}
		// O_EXCL: never write over a partition or an existing file
		f, err := os.OpenFile(args[3], os.O_WRONLY|os.O_CREATE|os.O_EXCL, 0o600)
		if err != nil {
			return "", err
		}
		if _, err = f.Write(out); err == nil {
			err = f.Sync()
		}
		if e := f.Close(); err == nil {
			err = e
		}
		return fmt.Sprintf("%x", sha256.Sum256(out)), err
	}
	return "", errors.New("pakai: vbtool info <img> | vbtool swap <hp> <recovery> <hasil>")
}

func main() {
	s, err := run(os.Args[1:])
	if err != nil {
		fmt.Fprintln(os.Stderr, "GAGAL:", err)
		os.Exit(1)
	}
	fmt.Println(s)
}
