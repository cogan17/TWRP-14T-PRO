# 📝 Catatan Rilis

[← Kembali ke README](README.md) · <img src="https://flagcdn.com/24x18/gb.png" width="22" alt=""> [English](CHANGELOG.en.md)

Versi teratas = versi terbaru. Paket tiap versi ada di [Releases](https://github.com/cogan17/TWRP-14T-PRO/releases) dan juga dibagikan lewat [Telegram](https://t.me/coganTWRP).

## v2.3 — 24 Des 2026

### ✨ Baru
- **Paket untuk 5 region lain:** Global, Eropa (EEA), Rusia, Turki dan Taiwan, di samping Indonesia. Tiap paket berisi `vendor_boot` stok region itu sendiri, jadi bisa dipasang pertama kali lewat PC tanpa recovery. ⚠️ **DWYOR:** hanya paket Indonesia yang diuji di HP.
- **Zip paket kini universal** untuk semua versi HyperOS **stok** Xiaomi 14T Pro (rothko). Zip hanya mengganti bagian recovery; bagian Android (modul kernel) diambil dari `vendor_boot` HP sendiri. ⚠️ Diuji di OS3.0.302.0.WNNIDXM; versi lain **DWYOR**, termasuk membuka enkripsi dengan pola/PIN. Custom ROM tidak didukung.
- **Setelah flash ROM stok di recovery**, flash zip ini juga sebelum reboot: recovery dipasang ke slot yang akan dipakai ROM baru.
- **Cadangan stok otomatis:** kalau `vendor_boot` masih stok, salinannya disimpan dulu ke `/sdcard/STOK-14TPro`. Kalau penyimpanan masih terkunci, zip berhenti tanpa menulis apa pun.
- Halaman **Tentang Kami** dengan lambang Cogan17: *Lainnya → Tentang Kami*.

### 🔧 Perbaikan
- File `.bat` dan `.img` tetap **hanya untuk versi HyperOS di nama paketnya**: di FASTBOOT, PC tidak bisa membaca `vendor_boot` HP.

## v2.2 — 16 Des 2026

### ✨ Baru
- **Konfirmasi versi HyperOS sebelum menulis.** `1-PASANG-TWRP.bat`, `2-KEMBALIKAN-STOK.bat` dan `5-UPDATE-LEWAT-TWRP.bat` menampilkan versi HyperOS paket dan baru menulis setelah kamu mengetik **Y**. HP di FASTBOOT atau recovery tidak bisa memberi tahu versinya sendiri, dan versi lain atau custom ROM bisa bootloop. Zip yang di-flash di TWRP juga menampilkan versinya.
- Layar TWRP yang masih berbahasa Inggris (pemulihan saat PIN atau pola aktif, snapshot, perangkat super) kini berbahasa Indonesia.

### 🔧 Perbaikan
- Kalau HP tidak bisa dinyalakan ulang otomatis setelah TWRP atau stok tertulis, BAT kini memberi tahu bahwa pemasangan sudah berhasil dan cara menyalakan HP, tanpa menyarankan memasang ulang.
- **Pemeriksaan sebelum rilis diperketat** (hasil audit 16 Des 2026): modul kernel, `bootconfig`, pustaka recovery dan sisa penanda di paket kini benar-benar menghentikan rilis bila ada yang salah, dan paket selalu dibuat dari commit yang dibangun. Tidak ada bukti rilis sebelumnya rusak; yang diperbaiki adalah pemeriksaannya.
- Untuk HyperOS OS3.0.302.0.WNNIDXM.

## v2.1 — 13 Nov 2026

### ✨ Baru
- Layar pembuka (splash) TWRP menampilkan **Maintained by cogan17**.

### 🔧 Perbaikan
- **Bar atas tidak lagi berantakan.** Di recovery tidak ada suhu CPU, jadi TWRP menaruh versi yang panjang (`3.7.1_14-Xiaomi_14T_Pro | Cogan17`) di bar atas, lalu jam di tengah menimpanya, tepat di bawah kamera. Sekarang seperti HyperOS: jam di kiri, tengah kosong untuk kamera, baterai di kanan. Versinya pindah ke bawah judul di layar utama.
- Baris versi di layar pembuka kini muat di layar (sebelumnya terpotong di kedua sisi).
- Untuk HyperOS OS3.0.302.0.WNNIDXM, dengan semua perbaikan v2.0.

Diuji owner di HP (14 Nov 2026, HyperOS 302): splash TWRP dan OrangeFox menampilkan *Maintained by cogan17*; bar atas TWRP jam di kiri, tengah kosong, baterai di kanan; versi tampil di bawah judul; backup Data 31 GB di OrangeFox berhasil.

## v2.0 — 9 Nov 2026

### 🔧 Perbaikan
- **Android tidak lagi melihat `ro.boot.selinux=permissive`.** Sejak v1.0, `vendor_boot` TWRP/OrangeFox membawa `androidboot.selinux=permissive` di cmdline, dan cmdline itu juga dipakai Android saat boot biasa. SELinux tetap *Enforcing*, tapi aplikasi pendeteksi (mis. Duck Detector) menandainya sebagai bahaya. Sekarang cmdline sama persis dengan stok (`bootopt=64S3,32N2,64N2`), dan recovery menjadi permissive sendiri tanpa memengaruhi Android.
- Pemeriksaan otomatis kini menolak image yang cmdline atau bootconfig-nya berbeda dari stok.
- Untuk HyperOS OS3.0.302.0.WNNIDXM, dengan batas CPU 2 GHz dari v1.9.

Diuji owner di HP (9 Nov 2026, HyperOS 302): TWRP v2.0 dan ofox-v1.4 terbuka, membuka data dengan pola, dan `getenforce` di Terminal recovery menunjukkan *Permissive*. Di Android, `/proc/bootconfig` tidak lagi berisi `selinux`, dan Duck Detector (22.30 WIB) menunjukkan SELinux *Enforcing* dan *System Properties* bersih (Boot: Clean), tidak lagi Danger.

## v1.9 — 7 Nov 2026

### 🔧 Perbaikan
- **HP tidak lagi sangat panas saat backup/restore.** Di recovery tidak ada sensor suhu chip dan rem panas seperti di Android, jadi CPU berjalan penuh sampai 3,4 GHz. Sekarang inti tengah dan besar dibatasi 2 GHz selama di recovery. Diuji owner di HP dengan batas yang sama (7 Nov 2026, di ruang ber-AC): HP hanya hangat, lama backup tidak berubah. Android tidak terpengaruh.
- Untuk HyperOS OS3.0.302.0.WNNIDXM, seperti v1.8.

## v1.8 — 4 Nov 2026

### ✨ Baru
- **Untuk HyperOS OS3.0.302.0.WNNIDXM** (update 4 Nov 2026). Modul kernel (kernel `6.1.157`) dan blob keamanan diambil dari ROM resmi 302. Firmware ini terbukti sama dengan yang dipasang di HP owner: md5 paket yang diunduh HP cocok, dan sha256 `boot` di slot baru HP sama dengan hasil ekstraksi.
- **v1.7 tetap untuk OS3.0.301.0.WNNIDXM.** Jangan memasang v1.8 di 301, atau v1.7 di 302.

Diuji owner di HP (5 Nov 2026, HyperOS 302): TWRP v1.8 terbuka dan membuka data dengan pola; dari TWRP, ofox-v1.2 dipasang lewat Instal Image, OrangeFox terbuka dan membuka data; Android menyala normal.

Diketahui: HP terasa sangat panas selama berada di recovery (TWRP maupun OrangeFox). Jangan berlama-lama di recovery dan jangan mengisi daya di sana; penyebabnya sedang diselidiki.

## v1.7 — 3 Nov 2026

### 🔧 Perbaikan
- Tulisan merah `E:String resource 'rothko_…' not found` saat TWRP dibuka sudah hilang. Teks peringatan kuning dari v1.6 kini juga ada di bahasa dasar (English) yang dimuat TWRP sebelum bahasa Indonesia. Isi dan letak peringatannya tidak berubah.

Diuji owner di HP (3 Nov 2026): di v1.6 peringatan kuning tampil di layar Pulihkan; di v1.7 tulisan merah saat TWRP dibuka sudah tidak muncul.

## v1.6 — 3 Nov 2026

### ✨ Baru
- **Peringatan kuning di layar Pulihkan:** geseran di layar ini **memulihkan** backup dan menimpa Data (foto dan Download tetap aman). Untuk menghapus backup, ketuk **Hapus Cadangan**.
- **Peringatan kuning saat menghapus backup:** geseran hanya menghapus backup itu; data di HP tidak berubah.
- Daftar partisi di layar Pulihkan sedikit lebih pendek supaya peringatan muat.

## v1.5 — 30 Okt 2026

### 🔧 Perbaikan
- **Restore Data di Android 16** tidak lagi gagal dengan `extractTarFork() ... 255` di folder `/data/user/0/…`. Sebelumnya wipe sebelum restore ikut menghapus `/data/data` yang sedang dipakai Android, sehingga data aplikasi tidak bisa dikembalikan.
- **Backup Data lebih kecil dan cepat**: data aplikasi tidak lagi tersimpan dua kali.

## v1.4 — 29 Okt 2026

### ✨ Baru
- **Zip paket bisa langsung di-flash di TWRP** (Install → zip → geser). Tak perlu ekstrak dan tak perlu memilih partisi. Zip mengecek HP & file, menulis TWRP ke `vendor_boot`, lalu memeriksa ulang. Kalau tidak cocok, tidak ada yang ditulis.

### 🔧 Perbaikan
- Tidak ada lagi *Invalid zip file format* saat zip paket dipasang di TWRP (sebelumnya zip harus diekstrak, dan file `TWRP-` mudah tertukar dengan `STOK-`).

## v1.3 — 29 Okt 2026

### 🔧 Perbaikan
- Menu yang salah sasaran dihapus: **Install Recovery Ramdisk** (pilihan ke-6 di Install Image), **Flash Current TWRP**, dan **reflash TWRP otomatis setelah flash ROM**. Di HP ini TWRP tinggal di `vendor_boot`, tapi menu-menu itu menulis ke `boot` — berisiko bootloop.
- Install Image kini benar-benar hanya 5 pilihan: `boot`, `init_boot`, `vendor_boot`, `dtbo`, `vbmeta`.

## v1.2 — 21 Okt 2026

### ✨ Baru
- Menu **Install Image** ringkas seperti Kernel Flasher: hanya `boot`, `init_boot`, `vendor_boot`, `dtbo`, `vbmeta`. Sebelumnya 33 partisi, banyak yang berbahaya kalau salah pilih.
- Label partisi dipendekkan (mis. `vendor_boot`), di Install Image dan Backup.

### 🔧 Perbaikan
- **Baterai selalu 100%** di TWRP — sekarang tampil persentase asli.

## v1.1 — 20 Okt 2026

### ✨ Baru
- **Update TWRP tanpa FASTBOOT**: dari PC dengan `5-UPDATE-LEWAT-TWRP.bat` (HP cukup di TWRP), atau langsung di HP lewat Install Image.
- Kembali ke stok tanpa PC (Install Image + file STOK).
- `TWRP-rothko-….img` dan `STOK-vendor_boot-….img` tersedia terpisah di Releases — tak perlu ekstrak zip di HP.
- **Bukti keaslian**: paket dan image ditandatangani digital; info build di `/BUILD-INFO.txt`.

## v1.0 — 20 Okt 2026

Rilis pertama, untuk HyperOS OS3.0.301.0.WNNIDXM (Android 16).

### ✨ Baru
- Boot ke recovery (vendor_boot dua fragmen, seperti stok).
- Layar sentuh.
- Buka data dengan **pola** (Gatekeeper); ikut otomatis kalau pola diganti. Second Space (999) dikenali.
- Backup / restore, fastbootd, MTP.
- Paket siap pakai dengan skrip `.bat`: pasang, kembali ke stok, ambil log.
