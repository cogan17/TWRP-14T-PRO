#!/bin/bash
# Rebuild the package zip of an archived version exactly as Verify made it then: run the
# "Package for end users" / "OrangeFox package" step of verify-image.yml at the build commit,
# on that commit's release/ templates, with the released image and stock image.
# usage (from a full clone): paket_arsip.sh <version> <build commit> <image> <stock image> <work dir> [twrp version]
#   the last argument is the TWRP release whose image goes in an OrangeFox package (3-KEMBALI-KE-TWRP.bat)
set -euo pipefail
ver=$1 commit=$2 img=$(realpath "$3") stok=$(realpath "$4") w=$5 twrp=${6:-}
fw=$(basename "$stok" .img); fw=${fw#STOK-vendor_boot-}
case $ver in ofox-*) p=OrangeFox step='OrangeFox package' ;; *) p=TWRP step='Package for end users' ;; esac
mkdir -p "$w/twrp" "$w/stock"
cp "$img" "$w/twrp/vendor_boot.img"; cp "$stok" "$w/stock/vendor_boot.img"
git worktree add -q --detach "$w/repo" "$commit"
git show "$commit:.github/workflows/verify-image.yml" | python3 -c '
import sys, yaml
name = sys.argv[1]
for j in yaml.safe_load(sys.stdin)["jobs"].values():
    for s in j["steps"]:
        if s.get("name") == name:
            print(s["run"]); sys.exit()
sys.exit("no step " + name)' "$step" > "$w/step.sh"
if [ $p = OrangeFox ]; then
  # then: the newest TWRP release; now: the TWRP version that was newest when this OrangeFox was built
  [ -n "$twrp" ] || { echo "OrangeFox needs the TWRP version" >&2; exit 1; }
  grep -q '^rel=\$(gh api' "$w/step.sh"
  sed -i "s/^rel=\$(gh api.*/rel=$twrp/" "$w/step.sh"
fi
(cd "$w" && VERSION=$fw BUILD_VER=$ver bash -e step.sh >/dev/null)
zip=$w/PAKET-$p-rothko-$fw.zip
# the image in the package must be the released one
python3 -I - "$zip" "$p-rothko-$fw.img" "$(sha256sum "$img" | cut -d' ' -f1)" <<'PY'
import hashlib, sys, zipfile
z = zipfile.ZipFile(sys.argv[1])
assert hashlib.sha256(z.read(sys.argv[2])).hexdigest() == sys.argv[3], "image in package differs"
PY
git worktree remove --force "$w/repo"
echo "$zip"
