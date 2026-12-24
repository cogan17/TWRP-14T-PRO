#!/sbin/sh
# Puts our recovery into the vendor_boot this phone already has; the Android part stays the phone's own,
# so it fits any stock HyperOS version. Used by the package zip (update-binary) and, in OrangeFox, after a
# ROM was installed (post_rom_flash_completion.sh).
#   $1 vbtool   $2 image or partition holding the recovery   $3 target slot (_a / _b)
# Prints lines for the screen; exit 0 = installed and read back, 1 = nothing changed, 2 = write failed.
vb=$1 src=$2 slot=$3
p=/dev/block/by-name/vendor_boot$slot
T=/tmp/universal
gagal() { echo "GAGAL: $1"; echo "Tidak ada yang ditulis."; rm -rf "$T"; exit 1; }
sum() { sha256sum "$1" | cut -d' ' -f1; }
tulis() { # write $1 to the partition and compare what is really on it, not the cached copy
  dd if="$1" of="$p" bs=4194304 2>/dev/null && sync || return 1
  echo 3 > /proc/sys/vm/drop_caches 2>/dev/null
  [ "$(sum "$p")" = "$(sum "$1")" ]
}

[ "$(getprop ro.product.device)" = rothko ] || gagal "ini bukan Xiaomi 14T Pro (rothko)."
case "$slot" in _a|_b) ;; *) gagal "slot tidak dikenal ($slot)." ;; esac
[ -b "$p" ] || gagal "partisi vendor_boot$slot tidak ditemukan."
rm -rf "$T"; mkdir -p "$T" && chmod 700 "$T" || gagal "tidak bisa memakai /tmp."
cat "$p" > "$T/lama.img" && [ "$(sum "$p")" = "$(sum "$T/lama.img")" ] || gagal "vendor_boot$slot tidak bisa dibaca."

info=$("$vb" info "$T/lama.img" 2>"$T/salah") || gagal "vendor_boot$slot bukan HyperOS stok atau TWRP/OrangeFox yang dikenal. $(cat "$T/salah")"
jenis=${info%% *} versi=${info#* }
echo "Slot $slot: $jenis, HyperOS $versi"

# stock is about to be replaced: keep a copy first, it is the way back for this exact version
if [ "$jenis" = STOK ]; then
  d=
  # encrypted storage shows scrambled names, so a readable Android folder means it is unlocked
  [ -d /data/media/0/Android ] && d=/data/media/0/STOK-14TPro
  [ -n "$d" ] || gagal "penyimpanan HP masih terkunci. Buka dulu dengan pola/PIN, supaya vendor_boot stok bisa dicadangkan."
  f=$d/STOK-vendor_boot-$versi.img
  mkdir -p "$d" || gagal "tidak bisa membuat folder cadangan."
  if ! cmp -s "$T/lama.img" "$f"; then
    # an existing file that differs is left alone
    [ ! -e "$f" ] || f=$d/STOK-vendor_boot-$versi-$(date +%Y%m%d%H%M%S).img
    cp "$T/lama.img" "$f.tmp" && sync && cmp -s "$T/lama.img" "$f.tmp" && mv "$f.tmp" "$f" ||
      { rm -f "$f.tmp"; gagal "cadangan stok tidak bisa disimpan (penyimpanan penuh?)."; }
  fi
  chown -R 1023:1023 "$d" 2>/dev/null; chmod 775 "$d"; chmod 664 "$f"
  echo "Cadangan stok: /sdcard/STOK-14TPro/${f##*/}"
fi

echo "Menggabungkan recovery dengan bagian Android milik HP ini..."
hasil=$("$vb" swap "$T/lama.img" "$src" "$T/baru.img" 2>"$T/salah") || gagal "$(cat "$T/salah")"
[ -n "$hasil" ] && [ "$(sum "$T/baru.img")" = "$hasil" ] || gagal "hasil penggabungan rusak."
[ "$(sum "$p")" = "$(sum "$T/lama.img")" ] || gagal "vendor_boot$slot berubah selama proses."

blockdev --setrw "$p" 2>/dev/null
if tulis "$T/baru.img"; then
  echo "Berhasil: recovery terpasang di slot $slot dan sudah dicek ulang."
  rm -rf "$T"; exit 0
fi
echo "GAGAL menulis vendor_boot$slot, mengembalikan isi semula..."
if tulis "$T/lama.img" || [ "$(sum "$p")" = "$(sum "$T/lama.img")" ]; then echo "Isi semula sudah kembali. HP tetap seperti sebelumnya."
else echo "Isi semula juga gagal ditulis. JANGAN reboot: flash ulang, atau pakai file STOK lewat PC (FASTBOOT)."; fi
rm -rf "$T"; exit 2
