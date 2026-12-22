#!/system/bin/sh
# Run by OrangeFox once a ROM has been installed and everything around it is done. The ROM came with its own
# vendor_boot in the other slot, i.e. without OrangeFox: put this OrangeFox in there, on top of the new ROM's
# own Android part. OrangeFox's built-in reflash copies the old Android part too, and stays off.
B=/system/bin; log=/tmp/universal.log
{
  kini=$(getprop ro.boot.slot_suffix)
  case "$(bootctl get-active-boot-slot 2>/dev/null)" in 0) slot=_a ;; 1) slot=_b ;; *) slot= ;; esac
  if [ -z "$slot" ]; then echo "GAGAL: slot berikutnya tidak terbaca."; r=1
  elif [ "$slot" = "$kini" ]; then echo "Slot tidak berganti, OrangeFox di slot $kini tidak disentuh."; r=0
  else
    echo "Memasang OrangeFox ke ROM baru..."
    sh $B/pasang-universal.sh $B/vbtool "/dev/block/by-name/vendor_boot$kini" "$slot"; r=$?
    [ $r = 1 ] && echo "ROM baru tetap bisa dinyalakan, tapi tanpa OrangeFox. Pasang lagi lewat zip paket."
  fi
} > $log 2>&1
cat $log
# the screen only takes messages when the installation has ended
(
  while IFS= read -r l; do
    n=0
    while [ $n -lt 60 ] && twrp "console_message $l" 2>/dev/null </dev/null | grep -q 'in progress'; do n=$((n + 1)); sleep 1; done
  done < $log
) >/dev/null 2>&1 &
exit $r
