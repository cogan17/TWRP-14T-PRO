# Masukan dari sesi CoganSU — 9 Nov 2026 (WIB)

Ditulis oleh sesi CoganSU atas permintaan owner ("Kerjakan di sesi TWRP saja"). **Selesai** (9 Nov 2026): **v2.0 / ofox-v1.4** (PR #105; OrangeFox: manifest `fox_16.0` dikunci ke 31 Okt karena perubahan upstream 8 Nov menambah `external/util-linux` yang bentrok dengan `libblkid`). cmdline `vendor_boot` = stok `bootopt=64S3,32N2,64N2`, recovery permissive sendiri (patch `patches/system_core/0001`), gate Verify cmdline/bootconfig = stok. **Diuji owner di HP** (22.30 WIB): kedua recovery membuka data dan `getenforce` = Permissive (patch `init` terbukti); Android `/proc/bootconfig` tanpa `selinux`, Duck Detector SELinux Enforcing, System Properties tidak lagi Danger. Paket diunduh owner (ARSIP 9 Nov) lalu semua artifact dihapus; perubahan berikutnya perlu Extract stock + build penuh. Bagian di bawah adalah catatan asal.

## Temuan: `vendor_boot` TWRP/OrangeFox membocorkan `androidboot.selinux=permissive` ke Android normal

- **Gejala** (Duck Detector, laporan 9 Nov 2026 16.44 WIB, HP dari boot 8 Nov ±17.49 WIB): *System Properties* **Danger** karena `ro.boot.selinux: permissive`. Laporan 6 Nov (sebelum `vendor_boot` TWRP/OrangeFox dipasang lagi) masih `enforcing`.
- **Bukti di HP** (owner, 9 Nov ±16.51 WIB, Android normal, bukan recovery):
  ```
  $ su -c 'cat /proc/bootconfig | grep -i selinux; getenforce'
  androidboot.selinux = "permissive"
  Enforcing
  ```
  SELinux yang berjalan tetap *Enforcing* (HyperOS `user` mengabaikan permintaan permissive), tetapi `ro.boot.selinux` ikut `permissive`. Ketidakcocokan itulah yang ditangkap pendeteksi.
- **Sumber**: `BoardConfig.mk:101`, sama di `twrp-14.1_a16` dan `orangefox`, sejak *Initial Release* (`7987908`):
  ```
  BOARD_VENDOR_CMDLINE := "bootopt=64S3,32N2,64N2 androidboot.selinux=permissive"
  ```
  Recovery rothko ada di `vendor_boot` (`BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true`), dan cmdline `vendor_boot` dipakai **juga saat Android boot biasa**, bukan hanya recovery.
- **Bukan dari CoganSU / Cogan Kernel**: keduanya tidak pernah menulis `androidboot.selinux` (dicek di kedua repo, 9 Nov).

## Yang perlu dikerjakan (setelah owner meminta)

1. Cocokkan dulu dengan cmdline `vendor_boot` **stok 302** (`extract-stock.yml` mencetak header `vendor_boot`, termasuk `cmdline`; atau `unpack_bootimg.py` pada `STOK-vendor_boot` v1.8). Dugaan: stok hanya `bootopt=64S3,32N2,64N2` tanpa `androidboot.selinux`. Pastikan dengan bukti, jangan menebak.
2. Hapus `androidboot.selinux=permissive` dari `BOARD_VENDOR_CMDLINE` di **kedua** branch, supaya Android normal kembali sama dengan stok.
3. Pastikan recovery tetap bisa bekerja tanpa parameter itu: periksa apakah TWRP/OrangeFox `fox_16.0` (build eng/userdebug) sudah permissive sendiri, atau perlu `setenforce 0` lewat `init.recovery.*.rc` yang hanya ada di ramdisk recovery. Uji di HP: TWRP dan OrangeFox boot, sentuh, dekripsi pola, mount Data, backup/restore kecil.
4. Uji Android normal sesudah flash: `cat /proc/bootconfig | grep -i selinux` harus kosong, `getprop ro.boot.selinux` kosong atau `enforcing`, `getenforce` = `Enforcing`, lalu Duck Detector *System Properties* tidak lagi Danger.
5. Rilis TWRP dan OrangeFox baru per firmware seperti biasa; catat di CHANGELOG bahwa versi lama membocorkan `ro.boot.selinux=permissive`.

Catatan: temuan *ADB Runtime* dan *Dangerous Apps* di laporan yang sama bukan urusan repo ini (adbd yang tetap jalan, dan SUSFS/HMA).

---

# Checkpoint — 9 Nov 2026 (WIB)

Sesi berikutnya: baca `CLAUDE.md` dan file ini, lalu lanjut **hanya setelah owner meminta**. Jangan otomatis mem-flash, menguji HP, atau membagikan paket.

## Status sekarang

- HP owner: HyperOS `OS3.0.302.0.WNNIDXM` (slot B), Cogan-Kernel r38, root aktif.
- Versi terbaru: **TWRP v2.1** (image sha256 `6fb12fb1…`) dan **OrangeFox ofox-v1.6** (`7af4e495…`, run Verify 43577004584), 302. Diuji owner di HP 14 Nov: v2.1 / ofox-v1.5 splash *Maintained by cogan17*, bar atas TWRP seperti HyperOS; ofox-v1.6 ✕ di nama backup tidak macet, backup Data menyimpan kunci (25.772× `found fscrypt policy`, 0× gagal). Isinya semua perbaikan v2.0 / ofox-v1.4 (cmdline sama dengan stok). Untuk 301: v1.7 / ofox-v1.1.
- **Audit eksternal ofox-v1.5 (14 Nov, owner):** 7 temuan dicek terhadap image ofox-v1.4 (`dab7b88c…`, isi recovery sama) dan sumber. Fakta tiap temuan benar, tapi tidak ada yang terbukti berbahaya di HP ini, jadi kode tidak diubah:
  1. ADB root tanpa otorisasi: bawaan semua TWRP/OrangeFox (TWRP v2.0 sama), dipakai 27 perintah adb di paket `.bat`, recovery tidak punya layar persetujuan. Ditanggapi dengan peringatan di Tanya Jawab.
  2. `persist.fstab` `formattable`: baris sama persis dengan `fstab.mt6989` stok; fs_mgr hanya memformat bila mount gagal **dan** partisi sudah kosong (`partition_wiped`).
  3. `FFiles/OF_Dynamic/dynamic-partition-functions.sh`: benar status mount diabaikan, tapi tidak dipanggil OrangeFox (hanya pustaka untuk zip ROM pihak ketiga); target gagal = direktori ramdisk, hilang saat reboot.
  4. Dua blok USB ADB (`init.rc` PID D001, `init.recovery.usb.rc` 4EE7): benar, tapi ADB terbukti jalan di HP; mengubahnya berisiko pada jalur log.
  5. `/dev/kmsg` 0666 (dari tree asal): recovery tidak menjalankan aplikasi pihak ketiga; tidak diubah tanpa tahu layanan mana yang butuh.
  6–7. `emulated_storage.sh` dan `prune_historic_logs.sh`: benar soal status keluar, tapi tidak dipanggil OrangeFox; prune hanya menghapus `recovery*.zip` lama di `Fox/logs`.
  Pembersihan kecil (blok `init.rc` ganda, import `init.recovery.mksh.rc` hilang, health 2.0 tanpa executable): semuanya bawaan TWRP, tidak berdampak.
- **Bug OrangeFox (14 Nov, terbukti dari log owner):** "kedipan" saat backup = recovery crash `std::out_of_range` di `gui/input.cpp` (kursor melewati akhir teks setelah nama backup dihapus/diganti dari luar) lalu menyala ulang (pid 408 → 690 → 756). Proses baru hanya melihat "Data already decrypted", peta kunci vold (`s_ce/s_de_policies`) kosong, sehingga backup Data mencatat 6.843× `failed to lookup fscrypt tar policy` (TWRP: 25.734× `found fscrypt policy`). Restore Data OrangeFox belum pernah diuji. Perbaikan: patch `patches-ofox/bootable_recovery/0001` (kursor dikembalikan ke akhir bila melewati panjang teks) untuk ofox-v1.6 (`7af4e495…`); diuji owner di HP 14 Nov: ✕ di tengah nama lalu ketik tidak macet, backup Data 47 GB 25.772× `found fscrypt policy`, 0× `failed to lookup`. Restore Data OrangeFox masih belum diuji.
- **Distribusi (diperbarui 16 Des 2026):** paket kembali di **GitHub Releases** seperti dulu (Verify menerbitkan pre-release otomatis setelah build), juga dibagikan di Telegram (https://t.me/coganTWRP). Arsip lama sudah diterbitkan ulang dari arsip owner: v1.2–v1.6, v1.8–v2.1 dan ofox-v1.0–v1.6 (tanpa v1.0, v1.1, v1.7), masing-masing PAKET + image + STOK, plus pre-release `runbook`. Tombol sekali pakai untuk itu (Rapikan arsip rilis, Lengkapi paket arsip, Arsip versi baru) sudah dihapus.
- Karena artifact ikut terhapus: versi berikutnya perlu **Extract stock blobs** lalu **Build TWRP** dan **Build OrangeFox** penuh (bukan jalur cepat).
- README punya ajakan saling menghargai di kotak CAUTION (PR #102).

## Riwayat singkat

- v1.0–v1.5 (20–30 Okt): boot, sentuh, dekripsi pola, backup/restore, zip bisa di-flash, perbaikan restore Data Android 16.
- v1.6–v1.7 (3 Nov): peringatan kuning di layar Pulihkan, hilangnya `E:String resource`.
- OrangeFox ofox-v1.0–v1.1 (30 Okt–3 Nov), buku manual OrangeFox (31 Okt).
- Firmware 302 (4–5 Nov): v1.8 / ofox-v1.2, diuji owner di HP; update HyperOS tanpa kehilangan root ([panduan](docs/update-hos.md)).
- Panas di recovery (5–7 Nov): tidak ada sensor suhu/rem panas di recovery; CPU dibatasi 2 GHz → v1.9 / ofox-v1.3.
- SELinux (9 Nov): `androidboot.selinux=permissive` bocor ke Android lewat cmdline `vendor_boot` → v2.0 / ofox-v1.4, diuji owner di HP.

## Belum terbukti / pertanyaan terbuka

- OrangeFox memakai manifest `fox_16.0` 31 Okt (dikunci di `build-ofox.yml`). Saat versi recovery OrangeFox yang dirombak sudah publik, buka kuncinya dan uji ulang.
- Update lewat OTA inkremental dengan partisi termodifikasi belum diuji (yang diuji: ROM penuh).
- Issue #83: uji ulang reset pabrik dengan login Google dulu (pengingat, bukan kewajiban).
- Beban sistem ±12 di recovery walau CPU menganggur (proses tertahan, belum diperiksa; kemungkinan tidak terkait panas).

## Langkah pertama berikutnya

Tidak ada pekerjaan yang tertunda. Owner membagikan v2.0 / ofox-v1.4 di Telegram. Tunggu permintaan owner berikutnya.
