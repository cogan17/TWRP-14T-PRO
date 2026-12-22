#!/usr/bin/env python3
"""Fetch one partition out of an official recovery ROM on Xiaomi's servers, without the other 6 GB.

usage: ota_partition.py <version>/<rom.zip> <partition> <sha256 of the partition> <out>
A recovery ROM is a zip holding an uncompressed payload.bin, so HTTP ranges reach the partition.
"""
import bz2, hashlib, lzma, struct, subprocess, sys
from concurrent.futures import ThreadPoolExecutor

HOSTS = ['cdnorg.d.miui.com', 'bkt-sgp-miui-ota-update-alisgp.oss-ap-southeast-1.aliyuncs.com', 'bigota.d.miui.com']
PIECE = 4 << 20


def curl(url, *args):
    return subprocess.run(['curl', '-sSf', '--retry', '3', '--retry-all-errors', *args, url],
                          capture_output=True, check=True).stdout


def fetch(url, part):
    def one(a, n):
        d = curl(url, '--max-time', '150', '-r', f'{a}-{a + n - 1}')
        if len(d) != n:
            raise ValueError(f'{len(d)} of {n} bytes')
        return d

    def get(a, n):  # one connection is slow
        with ThreadPoolExecutor(6) as t:
            return b''.join(t.map(lambda o: one(a + o, min(PIECE, n - o)), range(0, n, PIECE)))

    head = curl(url, '--max-time', '30', '-I').decode().lower().split('\n')
    size = int([h.split(':')[1] for h in head if h.startswith('content-length')][-1])
    tail = get(size - 65557, 65557)
    e = tail.rfind(b'PK\5\6')
    n, at = struct.unpack('<II', tail[e + 12:e + 20])
    z = tail.rfind(b'PK\6\6')
    if z >= 0:  # zip64
        n, at = struct.unpack('<QQ', tail[z + 40:z + 56])
    cd, p, off = get(at, n), 0, None
    while cd[p:p + 4] == b'PK\1\2':
        method, = struct.unpack('<H', cd[p + 10:p + 12])
        sizes = struct.unpack('<II', cd[p + 20:p + 28])
        ln, lx, lc = struct.unpack('<HHH', cd[p + 28:p + 34])
        lo, = struct.unpack('<I', cd[p + 42:p + 46])
        if cd[p + 46:p + 46 + ln] == b'payload.bin':
            x = cd[p + 46 + ln:p + 46 + ln + lx]
            while lo == 0xffffffff and x:
                k, l = struct.unpack('<HH', x[:4])
                if k == 1:
                    q = 4 + 8 * sizes.count(0xffffffff)
                    lo, = struct.unpack('<Q', x[q:q + 8])
                x = x[4 + l:]
            if method:
                raise ValueError('payload.bin is compressed')
            off = lo + 30 + sum(struct.unpack('<HH', get(lo + 26, 4)))
        p += 46 + ln + lx + lc
    head = get(off, 24)
    if head[:4] != b'CrAU':
        raise ValueError('no payload')
    m, s = struct.unpack('>QI', head[12:24])
    base = off + 24 + m + s
    for f, v in proto(get(off + 24, m)):
        if f == 13 and dict(proto(v))[1] == part.encode():
            return build([dict_op(o) for k, o in proto(v) if k == 8], dict(proto(dict(proto(v))[7])), base, get)
    raise ValueError(f'no partition {part}')


def proto(b):
    i = 0

    def varint():
        nonlocal i
        r = s = 0
        while True:
            c = b[i]
            i += 1
            r |= (c & 127) << s
            s += 7
            if c < 128:
                return r
    while i < len(b):
        k = varint()
        w = k & 7
        if w == 0:
            v = varint()
        else:
            n = varint() if w == 2 else {1: 8, 5: 4}[w]
            v = b[i:i + n]
            i += n
        yield k >> 3, v


def dict_op(o):
    return dict(proto(o)), [dict(proto(e)) for k, e in proto(o) if k == 6]


def build(ops, info, base, get):
    out = bytearray(info[1])
    parts = [(o[2], o[2] + o[3]) for o, _ in ops if o.get(3)]
    a = min(x for x, _ in parts)
    blob = get(base + a, max(y for _, y in parts) - a)
    for o, extents in ops:
        kind = o.get(1, 0)
        if kind in (6, 7):  # zero, discard
            continue
        d = {0: bytes, 1: bz2.decompress, 8: lzma.decompress}[kind](blob[o[2] - a:o[2] - a + o[3]])
        for e in extents:
            s, n = e.get(1, 0) * 4096, e[2] * 4096
            out[s:s + n] = d[:n].ljust(n, b'\0')
            d = d[n:]
    return out


def main():
    path, part, sha, dest = sys.argv[1:]
    for h in HOSTS:
        try:
            d = fetch(f'https://{h}/{path}', part)
        except Exception as e:  # next mirror; the hash below decides, not the server
            print(f'{h}: {e!r}', file=sys.stderr)
            continue
        if hashlib.sha256(d).hexdigest() == sha:
            with open(dest, 'wb') as f:
                f.write(d)
            return
        print(f'{h}: sha256 differs', file=sys.stderr)
    sys.exit(f'{part} of {path} not fetched')


main()
