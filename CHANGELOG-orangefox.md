# 📝 Catatan Rilis — OrangeFox

[← Panduan OrangeFox](docs/orangefox/README.md) · <img src="https://flagcdn.com/24x18/gb.png" width="22" alt=""> [English](CHANGELOG-orangefox.en.md)

Versi teratas = versi terbaru. Paket tiap versi ada di [Releases](https://github.com/cogan17/TWRP-14T-PRO/releases) (tag `ofox-…`) dan juga dibagikan lewat [Telegram](https://t.me/coganTWRP). Catatan rilis TWRP: [CHANGELOG.md](CHANGELOG.md).

## ofox-v1.10 — 22 Des 2026

### ✨ Baru
- **Paket untuk 5 region lain:** Global, Eropa (EEA), Rusia, Turki dan Taiwan, di samping Indonesia. Tiap paket berisi `vendor_boot` stok region itu sendiri, jadi bisa dipasang pertama kali lewat PC tanpa recovery. ⚠️ **DWYOR:** hanya paket Indonesia yang diuji di HP.
- **Zip paket kini universal** untuk semua versi HyperOS **stok** Xiaomi 14T Pro (rothko). Zip hanya mengganti bagian recovery; bagian Android (modul kernel) diambil dari `vendor_boot` HP sendiri. ⚠️ Diuji di OS3.0.302.0.WNNIDXM; versi lain **DWYOR**, termasuk membuka enkripsi dengan pola/PIN. Custom ROM tidak didukung.
- **OrangeFox bertahan setelah flash ROM stok di OrangeFox:** ia memasang dirinya ke slot ROM baru, dengan bagian Android milik ROM itu. Update lewat **Setelan** HyperOS tidak melewati recovery, jadi setelahnya OrangeFox tetap perlu dipasang lagi. ⚠️ Belum diuji di HP, **DWYOR**.
- **Cadangan stok otomatis:** kalau `vendor_boot` masih stok, salinannya disimpan dulu ke `/sdcard/STOK-14TPro`. Kalau penyimpanan masih terkunci, pemasangan berhenti tanpa menulis apa pun.
- Halaman **Tentang Kami** dengan lambang Cogan17: *Pengaturan → Tentang Kami*.

### 🔧 Perbaikan
- Halaman **Tentang**: tulisan `& amp;` kini tampil sebagai `&`.
- File `.bat` dan `.img` tetap **hanya untuk versi HyperOS di nama paketnya**: di FASTBOOT, PC tidak bisa membaca `vendor_boot` HP.

## ofox-v1.9 — 21 Des 2026

### ✨ Baru
- **Backup Penyimpanan Internal:** di **Cadangan Baru** kini ada **Penyimpanan Internal** (seluruh `/sdcard`: Download, DCIM, WhatsApp, `Android/media`, dan lainnya, milik pengguna utama). Simpan ke **flashdisk USB OTG**; OrangeFox menolak menyimpannya di penyimpanan internal itu sendiri. Saat dipulihkan, file yang sudah ada di HP tidak dihapus. ⚠️ **DWYOR:** memulihkan backup ini belum diuji di HP; simpan juga salinan file penting di PC.

### 🔧 Perbaikan
- Bar atas: **"CPU: °C" yang kosong** diganti sisa ruang penyimpanan. Recovery HP ini tidak punya sensor suhu CPU (hanya baterai dan pengisian daya), jadi angkanya tidak pernah muncul. Pilihan **Tampilkan suhu CPU** disembunyikan dan layar kunci hanya menampilkan baterai.
- Bar atas: **persen baterai tidak lagi menempel ke jam** saat jam di kanan.
- `3-KEMBALI-KE-TWRP.bat` tetap memasang TWRP **v2.2**.
- Untuk HyperOS OS3.0.302.0.WNNIDXM.

## ofox-v1.8 — 21 Des 2026

### ✨ Baru
- **USB OTG:** flashdisk yang diformat tanpa tabel partisi kini bisa dibaca (diambil dari tree OFRP rothko QCerberusQ).

### 🔧 Perbaikan
- **`.bat` hanya memakai `fastboot.exe` / `adb.exe` di foldernya sendiri.** Sebelumnya, kalau dijalankan dari folder lain, `.bat` bisa memakai fastboot lama dari program lain (Minimal ADB, alat flash) dan gagal dengan `partition does not exist`. Sekarang `.bat` berhenti sebelum menulis dan meminta paket diekstrak ke folder platform-tools.
- Panduan: **Pasang Image** tidak memeriksa file. Image yang rusak saat diunduh membuat HP muter di logo Mi, jadi pakai zip paket (memeriksa sha256) atau cocokkan sha256 image dulu.
- `3-KEMBALI-KE-TWRP.bat` tetap memasang TWRP **v2.2**.
- Untuk HyperOS OS3.0.302.0.WNNIDXM.

## ofox-v1.7 — 16 Des 2026

### ✨ Baru
- **Konfirmasi versi HyperOS sebelum menulis.** `1-PASANG-ORANGEFOX.bat`, `2-KEMBALIKAN-STOK.bat` dan `3-KEMBALI-KE-TWRP.bat` menampilkan versi HyperOS paket dan baru menulis setelah kamu mengetik **Y**. Zip yang di-flash juga menampilkan versinya.
- `3-KEMBALI-KE-TWRP.bat` memasang TWRP **v2.2**, diambil langsung dari rilis TWRP: nomor versi dan hash-nya dicocokkan dengan rilis itu.

### 🔧 Perbaikan
- `BACA-SAYA.txt`: setelah memasang, pilih **Reboot > System**, bukan Recovery. Recovery yang bermasalah bisa terus terulang kalau dibuka lewat Reboot > Recovery; masuk OrangeFox dari HP mati dengan Power + Volume Atas.
- Kalau HP tidak bisa dinyalakan ulang otomatis setelah OrangeFox atau stok tertulis, BAT kini memberi tahu bahwa pemasangan sudah berhasil dan cara menyalakan HP.
- **Pemeriksaan sebelum rilis diperketat** (hasil audit 16 Des 2026), sama seperti TWRP v2.2.
- Untuk HyperOS OS3.0.302.0.WNNIDXM.

## ofox-v1.6 — 14 Nov 2026

### 🔧 Perbaikan
- **OrangeFox tidak lagi macet saat memberi nama backup.** Bila nama dihapus dengan tombol ✕ (atau diganti nama otomatis) saat kursor ada di tengah teks, ketikan berikutnya membuat OrangeFox macet lalu menyala ulang sendiri (layar berkedip). Setelah menyala ulang, backup Data tidak lagi menyimpan kunci enkripsi folder, sehingga mungkin tidak bisa dipulihkan dengan benar. Sekarang kursor kembali ke akhir teks bila teksnya berubah.
- Backup Data yang dibuat di ofox-v1.5 setelah layar berkedip jangan dipakai untuk restore; buat backup baru.
- Untuk HyperOS OS3.0.302.0.WNNIDXM; `3-KEMBALI-KE-TWRP.bat` memasang TWRP **v2.1**.

Diuji owner di HP (14 Nov 2026, HyperOS 302): nama backup dihapus dengan ✕ saat kursor di tengah teks lalu diketik ulang, OrangeFox tidak macet; backup Data 47 GB di ofox-v1.6 menyimpan kunci enkripsi folder, 25.772× `found fscrypt policy` dan 0× `failed to lookup fscrypt` di `recovery.log` backup (setara TWRP). Restore Data dari backup OrangeFox belum diuji.

## ofox-v1.5 — 13 Nov 2026

### ✨ Baru
- Layar pembuka (splash) OrangeFox menampilkan **Maintained by cogan17** di bawah tulisan OrangeFox Recovery, juga setelah splash diubah di pengaturan.

### 🔧 Perbaikan
- `BUILD-INFO.txt`: link run kini berlabel "Build" (sebelumnya "Build TWRP", padahal itu run OrangeFox).
- Untuk HyperOS OS3.0.302.0.WNNIDXM; `3-KEMBALI-KE-TWRP.bat` memasang TWRP **v2.1**.

### ⚠️ Diketahui
- **Jangan backup Data di OrangeFox kalau layar sempat berkedip.** Kedipan itu tanda OrangeFox macet lalu menyala ulang sendiri. Pemicunya: nama backup dihapus dengan tombol ✕ (atau diganti nama otomatis) saat kursor ada di tengah teks, lalu kamu mengetik. Setelah menyala ulang, OrangeFox tidak lagi menyimpan kunci enkripsi folder ke dalam backup Data, jadi backup itu mungkin tidak bisa dipulihkan dengan benar. Untuk backup dan restore Data, pakai TWRP. Akan diperbaiki di ofox-v1.6.

Diuji owner di HP (14 Nov 2026, HyperOS 302): splash TWRP dan OrangeFox menampilkan *Maintained by cogan17*; bar atas TWRP jam di kiri, tengah kosong, baterai di kanan; versi tampil di bawah judul; backup Data 31 GB di OrangeFox berhasil.

## ofox-v1.4 — 9 Nov 2026

### 🔧 Perbaikan
- **Android tidak lagi melihat `ro.boot.selinux=permissive`.** Sejak v1.0, `vendor_boot` TWRP/OrangeFox membawa `androidboot.selinux=permissive` di cmdline, dan cmdline itu juga dipakai Android saat boot biasa. SELinux tetap *Enforcing*, tapi aplikasi pendeteksi (mis. Duck Detector) menandainya sebagai bahaya. Sekarang cmdline sama persis dengan stok (`bootopt=64S3,32N2,64N2`), dan recovery menjadi permissive sendiri tanpa memengaruhi Android.
- Pemeriksaan otomatis kini menolak image yang cmdline atau bootconfig-nya berbeda dari stok.
- Untuk HyperOS OS3.0.302.0.WNNIDXM; `3-KEMBALI-KE-TWRP.bat` memasang TWRP **v2.0**.

Diuji owner di HP (9 Nov 2026, HyperOS 302): TWRP v2.0 dan ofox-v1.4 terbuka, membuka data dengan pola, dan `getenforce` di Terminal recovery menunjukkan *Permissive*. Di Android, `/proc/bootconfig` tidak lagi berisi `selinux`, dan Duck Detector (22.30 WIB) menunjukkan SELinux *Enforcing* dan *System Properties* bersih (Boot: Clean), tidak lagi Danger.

## ofox-v1.3 — 7 Nov 2026

### 🔧 Perbaikan
- **HP tidak lagi sangat panas saat backup/restore.** Di recovery tidak ada sensor suhu chip dan rem panas seperti di Android, jadi CPU berjalan penuh sampai 3,4 GHz. Sekarang inti tengah dan besar dibatasi 2 GHz selama di recovery. Diuji owner di HP dengan batas yang sama (7 Nov 2026, di ruang ber-AC): HP hanya hangat, lama backup tidak berubah. Android tidak terpengaruh.
- Untuk HyperOS OS3.0.302.0.WNNIDXM; `3-KEMBALI-KE-TWRP.bat` memasang TWRP **v1.8** (rilis TWRP terbaru di GitHub).

## ofox-v1.2 — 4 Nov 2026

### ✨ Baru
- **Untuk HyperOS OS3.0.302.0.WNNIDXM** — firmware yang sama dengan TWRP v1.8 (modul kernel `6.1.157`, blob keamanan dari ROM resmi 302).
- `3-KEMBALI-KE-TWRP.bat` memasang TWRP **v1.8**.
- **ofox-v1.1 tetap untuk OS3.0.301.0.WNNIDXM.**

Diuji owner di HP (5 Nov 2026, HyperOS 302): TWRP v1.8 terbuka dan membuka data dengan pola; dari TWRP, ofox-v1.2 dipasang lewat Instal Image, OrangeFox terbuka dan membuka data; Android menyala normal.

Diketahui: HP terasa sangat panas selama berada di recovery (TWRP maupun OrangeFox). Jangan berlama-lama di recovery dan jangan mengisi daya di sana; penyebabnya sedang diselidiki.

## ofox-v1.1 — 3 Nov 2026

### ✨ Baru
- **Peringatan kuning di halaman backup** (Cadangkan → ketuk backup): **Geser untuk Mengembalikan** memulihkan backup dan menimpa Data (foto dan Download tetap aman). Untuk menghapus, ketuk **ikon tempat sampah** di kanan atas.
- **Peringatan kuning saat menghapus backup:** geseran hanya menghapus backup itu; data di HP tidak berubah.
- Teks peringatan mengikuti bahasa OrangeFox (Indonesia atau English).
- Paket kini berisi **PANDUAN-ORANGEFOX.html** (buku manual offline), dan `3-KEMBALI-KE-TWRP.bat` memasang TWRP **v1.6**.

Diuji owner di HP (3 Nov 2026): kedua peringatan kuning tampil dan terbaca, juga dengan tema gelap dan font kustom.

## ofox-v1.0 — 30 Okt 2026

Rilis pertama OrangeFox untuk rothko, firmware HyperOS OS3.0.301.0.WNNIDXM (Android 16).

### ✨ Baru
- **OrangeFox R12** (`fox_16.0`) dari device tree yang sama dengan TWRP: boot, layar sentuh, `vendor_boot` dua bagian seperti stok.
- Buka data dengan **pola** (Gatekeeper). Chip Weaver yang tidak bisa dipakai di recovery dilewati dengan cepat, jadi tidak macet di "Trying Decryption".
- Bahasa Indonesia bawaan, file manager lengkap, menu **Modul KernelSU**.
- Restore Data di Android 16 tidak gagal `extractTarFork() … 255`.
- Paket lengkap: zip bisa di-flash di TWRP/OrangeFox atau dipakai lewat PC (`1-PASANG-ORANGEFOX.bat`, `2-KEMBALIKAN-STOK.bat`, `3-KEMBALI-KE-TWRP.bat`).

### 🔒 Disembunyikan demi keamanan
- **Flash OrangeFox saat ini** dan reflash otomatis setelah flash ROM: me-repack `vendor_boot` dengan cara yang belum teruji di HP ini.

Diuji owner di HP (build uji 30 Okt 2026): boot, layar sentuh, dekripsi pola.
