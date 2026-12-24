#!/bin/bash
# Puts a recovery into a stock vendor_boot the way the phone does (vbtool), then has Google's tools read the
# result once more: Android part, dtb and cmdline from the stock image, recovery from ours, valid AVB hash.
# usage: cek_universal.sh <vbtool> <stock vendor_boot> <our vendor_boot> <out.img>   (~/mkbootimg, ~/avb)
set -euo pipefail
vb=$(realpath "$1") stok=$(realpath "$2") kita=$(realpath "$3") out=$(realpath "$4")
w=$(mktemp -d); trap 'rm -rf "$w"' EXIT; cd "$w"
"$vb" swap "$stok" "$kita" "$out"
for n in stok kita out; do python3 ~/mkbootimg/unpack_bootimg.py --boot_img "${!n}" --out u-$n > $n.txt; done
cl() { grep -m1 'vendor command line args' $1.txt; }
cmp u-out/vendor_ramdisk01 u-kita/vendor_ramdisk01
cmp u-out/dtb u-stok/dtb
[ "$(cl out)" = "$(cl stok)" ]
mkdir f-stok f-out
lz4 -dqc u-stok/vendor_ramdisk00 | (cd f-stok && cpio -idm --quiet --no-absolute-filenames)
zstd -dqc u-out/vendor_ramdisk00 | (cd f-out && cpio -idm --quiet --no-absolute-filenames)
[ "$(ls f-out | tr '\n' ' ')" = "first_stage_ramdisk lib " ]
[ -n "$(find f-out/lib/modules -name '*.ko' -print -quit)" ]
for d in lib first_stage_ramdisk; do diff -r --no-dereference f-out/$d f-stok/$d; done
cp "$out" vendor_boot.img
python3 ~/avb/avbtool.py verify_image --image vendor_boot.img
