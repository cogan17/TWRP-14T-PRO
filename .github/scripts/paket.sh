#!/bin/bash
# The package for end users, for one stock firmware: folder <out> and PAKET-<name>-rothko-$VERSION.zip next to it.
# usage: paket.sh <stock vendor_boot> <recovery image> <vbtool for the phone> <out> [<TWRP image> <its tag>]
# env: VARIANT (twrp/ofox), VERSION (firmware of this package), ACUAN (firmware the owner's phone runs), BUILD_VER
set -euo pipefail
R=$(cd "$(dirname "$0")/../../release" && pwd)
stok=$1 rec=$2 alat=$3 d=$4
if [ "$VARIANT" = ofox ]; then nama=OrangeFox; else nama=TWRP; fi
r=$nama-rothko-$VERSION.img s=STOK-vendor_boot-$VERSION.img
if [ "$VERSION" = "$ACUAN" ]; then ket='Versi acuan pembuat paket.'
else ket='BELUM diuji di HP untuk versi ini. Risiko sendiri (DWYOR).'; fi
# every text file of the package, once all are written: no @NAME@ may be left. grep status 1 = clean;
# 0 = found, 2 = scan failed. (A "! grep" line never stops a script: bash -e ignores negated commands.)
leftover() { local o s=0; o=$(grep -rlE '@[A-Z0-9_]+@' "$1" --include='*.bat' --include='*.txt' --include='*.html' --include='*.sh' --include=update-binary --include=updater-script) || s=$?
  [ "$s" = 1 ] || { echo "::error title=Template::placeholder left or scan failed (grep $s): $(echo $o)"; return 1; }; }
sum() { sha256sum "$d/$1" | cut -d' ' -f1; }
# fill <image> <its sha256> [sed options] <file>
fill() { sed -e "s/@VERSION@/$VERSION/g" -e "s/@ACUAN@/$ACUAN/g" -e "s/@KET@/$ket/g" -e "s/@TWRP_IMG@/$1/g" -e "s/@TWRP_SHA256@/$2/g" \
             -e "s/@STOCK_IMG@/$s/g" -e "s/@STOCK_SHA256@/$ss/g" -e "s/@VBTOOL_SHA256@/$vs/g" "${@:3}"; }
crlf='s/$/\r/' a=META-INF/com/google/android
mkdir -p "$d/$a"
cp "$rec" "$d/$r"; cp "$stok" "$d/$s"; cp "$alat" "$d/vbtool"
rs=$(sum "$r") ss=$(sum "$s") vs=$(sum vbtool)

if [ "$VARIANT" = twrp ]; then
  # Windows scripts and notes: names and hashes filled in, CRLF line endings
  for f in "$R"/*; do [ ! -f "$f" ] || fill "$r" "$rs" -e "$crlf" "$f" > "$d/$(basename "$f")"; done
  # makes the package zip flashable in TWRP (Install); runs on the phone, so LF
  for f in update-binary updater-script; do fill "$r" "$rs" "$R/$a/$f" > "$d/$a/$f"; done
else
  t=TWRP-rothko-$VERSION.img rel=$6
  cp "$5" "$d/$t"; ts=$(sum "$t")
  # the TWRP package files, filled in for one image; "TWRP" in their text becomes OrangeFox
  fox='s/TWRP/OrangeFox/g'
  fill "$r" "$rs" -e "$fox" -e "$crlf" "$R/1-PASANG-TWRP.bat" > "$d/1-PASANG-ORANGEFOX.bat"
  fill "$r" "$rs" -e "$fox" -e "$crlf" "$R/2-KEMBALIKAN-STOK.bat" > "$d/2-KEMBALIKAN-STOK.bat"
  fill "$t" "$ts" -e "$crlf" "$R/1-PASANG-TWRP.bat" > "$d/3-KEMBALI-KE-TWRP.bat"
  fill "$r" "$rs" -e "$fox" "$R/$a/update-binary" > "$d/$a/update-binary"
  fill "$r" "$rs" "$R/$a/updater-script" > "$d/$a/updater-script"
  cp "$R/pasang-universal.sh" "$d/"
  # the guide names all three images and both versions
  fill "$t" "$ts" -e "s/@OFOX_VER@/$BUILD_VER/g" -e "s/@TWRP_VER@/$rel/g" -e "$crlf" \
    "$R/orangefox/PANDUAN-ORANGEFOX.html" > "$d/PANDUAN-ORANGEFOX.html"
  cat > "$d/BACA-SAYA.txt" <<EOF
OrangeFox $BUILD_VER untuk Xiaomi 14T Pro (rothko) - firmware $VERSION
$ket
Data di HP tidak dihapus oleh paket ini. Panduan lengkap:
https://github.com/cogan17/TWRP-14T-PRO/blob/HEAD/docs/orangefox/README.md

ISI
  1-PASANG-ORANGEFOX.bat : pasang OrangeFox lewat PC (FASTBOOT)
  2-KEMBALIKAN-STOK.bat  : kembalikan vendor_boot stok (tanpa recovery kustom)
  3-KEMBALI-KE-TWRP.bat  : pasang lagi TWRP $rel lewat PC (FASTBOOT)
  $r
  $t
  $s
  PANDUAN-ORANGEFOX.html : panduan lengkap, bisa dibuka offline
  META-INF, vbtool, pasang-universal.sh : supaya zip ini bisa di-flash
               di TWRP/OrangeFox, untuk semua versi HyperOS stok

VERSI HYPEROS
  Zip lewat recovery : semua versi HyperOS stok 14T Pro. Bagian Android
               diambil dari HP sendiri; vendor_boot stok dicadangkan ke
               penyimpanan internal, folder STOK-14TPro. Salin ke PC.
               Versi acuan $ACUAN; versi lain DWYOR.
  File .bat dan .img : HANYA untuk $VERSION.

CARA PASANG
  Lewat TWRP : salin zip ini ke HP (tidak perlu diekstrak),
               lalu di TWRP pilih Install > zip ini > geser.
  Lewat OrangeFox (update): Berkas > ketuk zip ini > Pasang Zip.
  Lewat PC   : ekstrak ke folder platform-tools, HP di FASTBOOT
               (Power + Volume Bawah), klik dua kali 1-PASANG-ORANGEFOX.bat.
  Lalu Reboot > System (bukan Recovery: recovery yang bermasalah
  akan terus terulang). Masuk OrangeFox dari HP mati:
  tahan Power + Volume Atas.

KEMBALI
  Ke TWRP : HP di FASTBOOT, klik dua kali 3-KEMBALI-KE-TWRP.bat.
  Ke stok : HP di FASTBOOT, klik dua kali 2-KEMBALIKAN-STOK.bat.
  HP terus masuk recovery? Tahan Power + Volume Bawah sampai FASTBOOT.

JANGAN: reset pabrik / Format Data dari recovery (memicu FRP),
        OTA dan pasang Magisk/KernelSU dari menu OrangeFox.
Di OrangeFox, "Muat" = Mount. Memasang file lewat Berkas.

SHA256
  $rs  $r
  $ts  $t
  $ss  $s
EOF
  sed -i "$crlf" "$d/BACA-SAYA.txt"
fi
leftover "$d"
command -v zip >/dev/null 2>&1 || { sudo apt-get update -q && sudo apt-get install -y -q zip; }
z=$PWD/PAKET-$nama-rothko-$VERSION.zip
(cd "$d" && zip -qr "$z" .)
echo "::notice title=Paket $nama $BUILD_VER $VERSION::$r sha256 $rs; $s sha256 $ss"
