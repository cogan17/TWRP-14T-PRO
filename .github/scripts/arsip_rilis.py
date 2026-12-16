#!/usr/bin/env python3
"""Sort an archive of old TWRP/OrangeFox files into one folder per version.

usage: arsip_rilis.py <downloaded-assets-dir> <work-dir> <plan-dir>

Every recovery image says what it is in /BUILD-INFO.txt (product, version, firmware, build commit,
date), so folder and file names in the archive do not matter. Zips are opened recursively; a
PAKET zip belongs to the version whose image it carries. Writes <plan-dir>/<version>/ with the
usual release names and <plan-dir>/plan.tsv: version product firmware commit date image-sha256.
"""
import hashlib, io, os, re, shutil, struct, sys, zipfile
import zstandard

src, work, plan = sys.argv[1:4]

def sha(p):
    h = hashlib.sha256()
    with open(p, 'rb') as f:
        for b in iter(lambda: f.read(1 << 20), b''):
            h.update(b)
    return h.hexdigest()

def build_info(data):
    """BUILD-INFO.txt from the recovery ramdisk of a vendor_boot v4 image, or None."""
    if data[:8] != b'VNDRBOOT':
        return None
    page, vrsize = struct.unpack_from('<I', data, 12)[0], struct.unpack_from('<I', data, 24)[0]
    hsize, dtbsize = struct.unpack_from('<2I', data, 28 + 2048 + 4 + 16)
    tnum, tesize = struct.unpack_from('<2I', data, 28 + 2048 + 4 + 16 + 16 + 4)
    pad = lambda x: (x + page - 1) // page * page
    ram = pad(hsize); tbl = ram + pad(vrsize) + pad(dtbsize)
    for i in range(tnum):
        size, off = struct.unpack_from('<2I', data, tbl + i * tesize)
        frag = data[ram + off:ram + off + size]
        if frag[:4] != b'\x28\xb5\x2f\xfd':
            continue
        c = zstandard.ZstdDecompressor().stream_reader(io.BytesIO(frag)).read()
        pos = 0
        while c[pos:pos + 6] == b'070701':
            fs, ns = int(c[pos + 54:pos + 62], 16), int(c[pos + 94:pos + 102], 16)
            name = c[pos + 110:pos + 109 + ns].decode()
            ds = pos + ((110 + ns + 3) & ~3)
            if name == 'BUILD-INFO.txt':
                return c[ds:ds + fs].decode()
            if name == 'TRAILER!!!':
                break
            pos = ds + ((fs + 3) & ~3)
    return None

def parse(info):
    m = re.search(r'^(TWRP|OrangeFox) Xiaomi 14T Pro \(rothko\) (\S+) - firmware (\S+)', info, re.M)
    c = re.search(r'Dibangun di\s*:.*@ ([0-9a-f]{7,40})', info)
    d = re.search(r'Tanggal\s*:\s*(.+)', info)
    if not (m and c and d):
        return None
    return dict(product=m[1], version=m[2], fw=m[3], commit=c[1], date=d[1].strip())

# 1. unpack every zip that is not a package (ARSIP-*.zip, the uploaded archives), recursively
os.makedirs(work, exist_ok=True)
todo = [os.path.join(dp, f) for dp, _, fs in os.walk(src) for f in fs]
files = []
while todo:
    p = todo.pop()
    n = os.path.basename(p)
    if n.lower().endswith('.zip') and not n.startswith('PAKET-'):
        dest = os.path.join(work, hashlib.sha1(p.encode()).hexdigest()[:10])
        zipfile.ZipFile(p).extractall(dest)
        todo += [os.path.join(dp, f) for dp, _, fs in os.walk(dest) for f in fs]
    else:
        files.append(p)

# 2. recovery images and stock images
versions, stock, unknown, runbook = {}, {}, [], []
for p in sorted(files):
    n = os.path.basename(p)
    if 'runbook' in p.lower() and not n.lower().endswith('.img'):
        runbook.append(p); continue
    if not n.endswith('.img'):
        if not n.startswith('PAKET-'):
            unknown.append(p)
        continue
    data = open(p, 'rb').read()
    info = build_info(data)
    if n.startswith('STOK-vendor_boot-'):
        fw = n[len('STOK-vendor_boot-'):-4]
        h = hashlib.sha256(data).hexdigest()
        if stock.setdefault(fw, (h, p))[0] != h:
            sys.exit(f'::error::two different stock images for {fw}: {p}')
        continue
    meta = parse(info) if info else None
    if not meta:
        unknown.append(p); continue
    h = hashlib.sha256(data).hexdigest()
    v = versions.setdefault(meta['version'], dict(meta, sha=h, img=p, paket=None))
    if v['sha'] != h:
        sys.exit(f"::error::two different images claim {meta['version']}: {v['img']} and {p}")

# 3. packages: the version whose image is inside. A version kept only as a package (no loose
#    image) is read from the image in the package; so is a stock image no other file had.
by_sha = {v['sha']: v for v in versions.values()}
for p in sorted(files):
    if not os.path.basename(p).startswith('PAKET-'):
        continue
    z = zipfile.ZipFile(p)
    owner = None
    for n in z.namelist():
        b = os.path.basename(n)
        if b.startswith('STOK-vendor_boot-') and b.endswith('.img'):
            fw, data = b[len('STOK-vendor_boot-'):-4], z.read(n)
            h = hashlib.sha256(data).hexdigest()
            if fw not in stock:
                out = os.path.join(work, 'stok-' + b); open(out, 'wb').write(data)
                stock[fw] = (h, out)
            elif stock[fw][0] != h:
                sys.exit(f'::error::{p}: stock image for {fw} differs from the others')
        if not re.match(r'(TWRP|OrangeFox)-rothko-.*\.img$', b) or not os.path.basename(p).startswith('PAKET-' + b.split('-')[0]):
            continue
        data = z.read(n); h = hashlib.sha256(data).hexdigest()
        v = by_sha.get(h)
        if not v:
            meta = parse(build_info(data) or '')
            if not meta or meta['version'] in versions:
                continue
            out = os.path.join(work, hashlib.sha1(p.encode()).hexdigest()[:10] + '-' + b); open(out, 'wb').write(data)
            v = versions[meta['version']] = by_sha[h] = dict(meta, sha=h, img=out, paket=None)
        owner = v
    if not owner:
        unknown.append(p); continue
    if owner['paket'] and sha(owner['paket']) != sha(p):
        sys.exit(f"::error::two different packages for {owner['version']}")
    owner['paket'] = p

# 4. one folder per version, the usual release names
os.makedirs(plan, exist_ok=True)
rows = []
for ver, v in sorted(versions.items(), key=lambda kv: kv[1]['date']):
    d = os.path.join(plan, ver); os.makedirs(d, exist_ok=True)
    fw, pr = v['fw'], v['product']
    shutil.copyfile(v['img'], os.path.join(d, f'{pr}-rothko-{fw}.img'))
    if v['paket']:
        shutil.copyfile(v['paket'], os.path.join(d, f'PAKET-{pr}-rothko-{fw}.zip'))
    if fw in stock:
        shutil.copyfile(stock[fw][1], os.path.join(d, f'STOK-vendor_boot-{fw}.img'))
    rows.append('\t'.join([ver, pr, fw, v['commit'], v['date'], v['sha']]))
open(os.path.join(plan, 'plan.tsv'), 'w').write('\n'.join(rows) + '\n')
if runbook:
    d = os.path.join(plan, '_runbook'); os.makedirs(d, exist_ok=True)
    for p in runbook:
        shutil.copyfile(p, os.path.join(d, os.path.basename(p).replace(' ', '-')))

for r in rows:
    print(r)
print('stock:', ', '.join(f'{fw} {h[:12]}' for fw, (h, _) in sorted(stock.items())))
print('runbook:', ', '.join(os.path.basename(p) for p in runbook) or '-')
print('not used:', ', '.join(os.path.relpath(p, src) if p.startswith(src) else os.path.basename(p) for p in unknown) or '-')
