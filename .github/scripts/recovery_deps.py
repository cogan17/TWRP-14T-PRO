#!/usr/bin/env python3
"""Make every 64-bit ELF in a recovery ramdisk loadable.

TWRP's relink lists copy fixed library versions (keystore2-V1, keymint-V1) while
vold already links newer ones (V4, V3), and system servicemanager is a bootstrap
binary whose interpreter /system/bin/bootstrap/linker64 does not exist in
recovery. Both left TWRP unable to start.

usage: recovery_deps.py <ramdisk root> [<library dir or soong .intermediates>...]

Missing NEEDED libraries are copied into <root>/system/lib64 from the given dirs
(directly in a dir, or in an arm64 shared-variant dir under .intermediates); a
missing interpreter becomes a symlink to the /system/bin linker of the same name.
Every change is printed. Exits 1 if something cannot be resolved, or if a library or
interpreter it finds is not a regular 64-bit ELF for the same machine (an empty file or a
directory named like a library is not loadable). Exits 2 if <root> is missing or holds no
64-bit ELF at all: an empty tree must not pass as "nothing missing".
"""
import os
import re
import shutil
import subprocess
import sys

LIBDIRS = ('system/lib64', 'vendor/lib64', 'odm/lib64')  # linker default paths in recovery
VARIANTS = ('android_recovery_arm64_armv8-a_shared', 'android_arm64_armv8-a_shared')
SKIP = ('first_stage_ramdisk', 'lib')  # normal-boot files and kernel modules

root, sources = sys.argv[1], sys.argv[2:]
if not os.path.isdir(root):
    print(f'::error title=No ramdisk::{root} is not a directory', file=sys.stderr)
    sys.exit(2)


def readelf(path):
    """NEEDED libraries and interpreter, from one readelf run."""
    r = subprocess.run(['readelf', '-dlW', path], capture_output=True, text=True)
    # a readelf failure must not look like "no dependencies" and silently pass the gate
    if r.returncode != 0:
        sys.exit(f'::error title=Unreadable ELF::readelf -dl failed on {path}: {r.stderr.strip()}')
    return (re.findall(r'Shared library: \[(.+?)\]', r.stdout),
            re.findall(r'program interpreter: (.+?)\]', r.stdout))


def machine(path):
    """e_machine of a regular 64-bit little-endian ELF file, else None."""
    if not os.path.isfile(path):
        return None
    with open(path, 'rb') as f:
        h = f.read(20)
    return int.from_bytes(h[18:20], 'little') if len(h) == 20 and h[:6] == b'\x7fELF\x02\x01' else None


def elfs():
    for dp, dns, fns in os.walk(root):
        if dp == root:
            dns[:] = [d for d in dns if d not in SKIP]
        for fn in fns:
            p = os.path.join(dp, fn)
            if not os.path.islink(p):
                with open(p, 'rb') as f:
                    if f.read(5) == b'\x7fELF\x02':
                        yield p


def index():
    found = {}
    for s in sources:
        for dp, _, fns in os.walk(s):
            v = os.path.basename(dp)
            if dp != s and v not in VARIANTS:
                continue
            for fn in fns:
                # earlier dirs win; under .intermediates the recovery variant beats the system one
                if fn.endswith('.so') and (fn not in found or v == VARIANTS[0] and found[fn][1] == VARIANTS[1]):
                    found[fn] = (os.path.join(dp, fn), v)
    return {k: p for k, (p, _) in found.items()}


def rel(p):
    return '/' + os.path.relpath(p, root)


def present(path):
    """Where the phone path ends up in the ramdisk, or None. Symlinks (also absolute ones and
    in parent dirs) resolve inside the ramdisk, so a dangling or looping link counts as missing."""
    todo, cur, hops = [x for x in path.split('/') if x], '', 0
    while todo:
        x = todo.pop(0)
        if x == '..':
            cur = cur.rsplit('/', 1)[0]
        elif x != '.':
            p = root + cur + '/' + x
            if os.path.islink(p):
                hops += 1
                if hops > 40:
                    return None
                t = os.readlink(p)
                if t.startswith('/'):
                    cur = ''
                todo = [y for y in t.split('/') if y] + todo
            elif os.path.lexists(p):
                cur += '/' + x
            else:
                return None
    return root + cur


libs, unresolved, invalid = None, {}, {}
while True:
    missing, count = {}, 0
    for p in elfs():
        count += 1
        needed, interps = readelf(p)
        m = machine(p)
        for n in needed:
            hit = next((x for x in (present(f'/{d}/{n}') for d in LIBDIRS) if x), None)
            if not hit:
                missing.setdefault(n, rel(p))
            elif machine(hit) != m:
                invalid.setdefault(rel(hit), rel(p))
        for interp in interps:
            dst = root + interp
            hit = present(interp)
            if hit:
                if machine(hit) != m:
                    invalid.setdefault(rel(hit), rel(p))
                continue
            target = '/system/bin/' + os.path.basename(interp)
            if not os.path.lexists(dst) and present(target):
                os.makedirs(os.path.dirname(dst), exist_ok=True)
                os.symlink(target, dst)
                print(f'{interp} -> {target} (interpreter of {rel(p)})')
            else:
                unresolved[interp] = rel(p)
    if missing and libs is None:
        libs = index()
    added = False
    for n, by in sorted(missing.items()):
        if libs and n in libs:
            shutil.copy2(libs[n], os.path.join(root, 'system/lib64', n))
            print(f'/system/lib64/{n} (needed by {by})')
            added = True
        else:
            unresolved[n] = by
    if not added:
        break
    unresolved, invalid = {}, {}

if count == 0:
    print(f'::error title=No ELF::no 64-bit ELF under {root} (outside {", ".join(SKIP)})', file=sys.stderr)
    sys.exit(2)

for n, by in sorted(unresolved.items()):
    print(f'::error title=Missing in recovery::{n} needed by {by}', file=sys.stderr)
for n, by in sorted(invalid.items()):
    print(f'::error title=Not loadable::{n} (used by {by}) is not a regular 64-bit ELF for the same machine', file=sys.stderr)
sys.exit(1 if unresolved or invalid else 0)
