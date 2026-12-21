# Aturan untuk asisten AI di repo ini

Recovery untuk Xiaomi 14T Pro (`rothko`, HyperOS, Android 16) di `cogan17/TWRP-14T-PRO`. Tree asal dari [JonesqPacMan](https://github.com/JonesqPacMan/android_device_xiaomi_rothko_twrp); kredit lengkap di [docs/keaslian-dan-kredit.md](docs/keaslian-dan-kredit.md). Cara kerja ini diambil dari [Cogan-Kernel/CLAUDE.md](https://github.com/cogan17/Cogan-Kernel/blob/main/CLAUDE.md) (owner, 29 Okt 2026).

## Tanpa atribusi AI

- Author dan committer memakai identitas owner: `git config user.name Cogan` dan `git config user.email 79615344+cogan17@users.noreply.github.com`.
- Pesan commit **tanpa** `Co-Authored-By: Claude …`, `Claude-Session: …` atau atribusi AI lain. Pesan commit dan PR dalam bahasa Indonesia.
- Deskripsi PR **tanpa** footer "Generated with Claude Code" atau tautan sesi. Tag rilis berupa annotated tag berisi catatan rilis, tanpa baris AI.
- Branch kerja memakai nama biasa: `feat/…`, `fix/…`, `docs/…`, `chore/…`. Perubahan masuk ke `twrp-14.1_a16` lewat PR (squash).

## Waktu

- Waktu untuk owner selalu ditulis dalam **WIB** (Jakarta, UTC+7), misalnya "17.29 WIB". Kalau sumbernya UTC (GitHub, log), ubah dulu ke WIB.

## Isi repo

- **`twrp-14.1_a16`** (default): TWRP 14.1, device tree, dokumen, paket rilis (`release/`), workflow. Firmware acuan ada di `.github/firmware.env`.
- **`orangefox`**: varian OrangeFox `fox_16.0`, memakai device tree yang sama ditambah `vendorsetup.sh`, pengaturan `OF_*` dan `patches-ofox/`. Setiap push ke branch ini memicu *Build OrangeFox* (±2 jam), kecuali yang hanya menyentuh dokumen/`release/`; perubahan yang bukan untuk build diberi `[skip ci]`. Sejak 21 Des 2026 *Build OrangeFox* juga punya tombol (`workflow_dispatch`), untuk perubahan yang dulu masuk dengan `[skip ci]`. Isi `twrp-14.1_a16` (dokumen, skrip, `CHANGELOG-orangefox`) di-merge ke `orangefox` supaya Verify memakai versi yang sama. Sumber OrangeFox dikunci di `.github/ofox-pins.txt` (branch `orangefox`, sejak ofox-v1.7): manifest saja tidak cukup, karena 45 proyeknya mengikuti branch dan build 16 Des 2026 gagal setelah `fox_16.0` bergerak. Naikkan revisinya hanya dengan sengaja, lalu salin ulang file tema.
- **Rilis OrangeFox**: versi dari judul `## ofox-vX.Y` teratas di `CHANGELOG-orangefox.md` dan `.en.md` (harus sama). Verify menerbitkan pre-release `OrangeFox ofox-vX.Y` (lihat **Distribusi**); `3-KEMBALI-KE-TWRP.bat` memakai image dari **rilis** TWRP terbaru (tag `vX.Y`) yang punya image untuk firmware yang sama; label = tag itu dan unduhannya dicocokkan dengan digest rilis, jadi Verify TWRP dijalankan (dan terbit) dulu. Paket berisi `1-PASANG-ORANGEFOX.bat`, `2-KEMBALIKAN-STOK.bat`, `3-KEMBALI-KE-TWRP.bat`, `OrangeFox-….img` dan `STOK-….img`, dengan attestation.
- **Hapus log run lama**: workflow tombol; menyimpan `keep` run terbaru per workflow, run sukses terakhir dan `STOCK_RUN`; `keep` = `semua` menghapus semua run yang sudah selesai. Jangan menghapus run lain secara manual tanpa memastikan artifact-nya tidak dipakai. Paket OrangeFox mengambil image TWRP dari rilis, bukan artifact, jadi menghapus log run lama tidak memengaruhinya.
- **Branch dijaga ruleset GitHub** (`lindungi-branch-utama`): `twrp-14.1_a16` dan `orangefox` tidak bisa dihapus atau di-force-push. "Automatically delete head branches" aktif, jadi branch PR biasa terhapus sendiri setelah merge — tidak perlu dihapus manual.
- **Alur build**: *Build TWRP* (±80 menit, hanya lewat tombol atau saat `build-twrp.yml` berubah) → *Verify* (otomatis, ±3 menit) memecah image jadi dua fragmen seperti stok, menjalankan gate, lalu membuat paket (artifact). Perubahan yang hanya menyentuh `recovery/root`, `prebuilt/dtb`, templat `release/`, dokumen atau workflow/skrip cukup lewat *Verify* manual (jalur cepat) dengan run build terakhir; perubahan lain sejak build itu (BoardConfig, patch, `bootctrl`, `init`, `firmware.env`, kunci sumber, …) ditolak Verify ("Full build needed"). Setelah build otomatis, Verify memakai commit yang dibangun (`head_sha`), bukan ujung branch.
- **Dokumen dua bahasa**: semua yang terjangkau dari README punya versi Indonesia (utama) dan English (`*.en.md`), termasuk `arsip/`. Isi paket rilis (`.bat`, `BACA-SAYA.txt`, `PANDUAN-TWRP.html`) boleh hanya Indonesia.
- **Isi tiap bahasa harus sesuai bahasanya**: bagian English tidak boleh menyalin teks Indonesia, dan sebaliknya.
- **Distribusi**: sejak 16 Des 2026 (owner) paket kembali diterbitkan di **GitHub Releases** seperti dulu: Verify menerbitkan pre-release otomatis setelah build (input `rilis` bawaan nyala; matikan untuk build uji) berisi `PAKET-…zip`, image dan `STOK-vendor_boot`, dengan attestation; paket juga dibagikan di Telegram (https://t.me/coganTWRP). Riwayat: 7 Nov–16 Des paket hanya lewat Telegram dan owner menghapus semua rilis, tag dan artifact (7 Nov); 16 Des arsip lama (v1.2–v2.1 tanpa v1.0, v1.1, v1.7; ofox-v1.0–v1.6) diterbitkan ulang lewat tombol sekali pakai (sudah dihapus): tag arsip ada di commit tombol karena token Actions tidak boleh membuat tag di commit lama yang workflow-nya berbeda, commit build dari `BUILD-INFO` ditautkan di catatan rilis, dan PAKET yang hilang dibuat ulang dengan langkah paket Verify di commit build. Artifact Extract stock dan Build sudah hilang: versi berikutnya perlu *Extract stock blobs* lalu *Build TWRP* / *Build OrangeFox* penuh, bukan jalur cepat. Setiap rilis baru: beri owner link rilis dan sha256 image untuk diumumkan, lalu arahkan tombol **Unduh TWRP** / **Unduh OrangeFox** di README (ID+EN) ke tag barunya lewat PR (semua rilis pre-release, jadi `/releases/latest` tidak bisa dipakai).
- **Rilis per versi** (sampai v1.8, dan lagi sejak 16 Des 2026): versi diambil dari judul `## vX.Y` teratas di `CHANGELOG.md` dan `CHANGELOG.en.md` (harus sama). Setiap versi punya rilis dan tag sendiri, berisi "Baru" dan "Perbaikan", dan **tidak pernah dihapus atau ditimpa** (`replace` hanya dipakai bila owner memintanya). Rilis berisi zip paket (bisa di-flash di TWRP atau dipakai lewat PC), `TWRP-….img` dan `STOK-vendor_boot-….img`, dengan tanda tangan attestation.

## Pelajaran yang tetap berlaku

- **Image harus mengikuti struktur stok.** TWRP tinggal di `vendor_boot` dengan dua fragmen: platform (`lib/modules`, `first_stage_ramdisk`, harus **identik dengan stok** karena dipakai Android saat boot normal) dan `recovery`. Jangan menulis TWRP ke `boot` atau `init_boot`; menu yang melakukannya (repack tools) dimatikan sejak v1.3.
- **Diagnosa dengan bukti, bukan keyakinan.** Bandingkan artefak yang berhasil dengan yang rusak sebelum mengubah kode. Tulis jelas mana yang terukur lokal, mana yang sudah dibuktikan CI, dan mana yang sudah dibuktikan di HP.
- **Gate gagal, bukan lolos diam-diam.** Gate Verify (fragmen, ukuran, dtb, modul, fstab, library) menghentikan rilis. Jangan pernah mengubahnya jadi peringatan. Pemeriksaan memakai status perintahnya sendiri (`cmp`, `diff`, `grep`), bukan isi teks keluaran: folder modul yang hilang, `bootconfig` yang beda satu byte, penanda `@…@` yang tersisa di paket, atau ramdisk tanpa ELF / library kosong harus gagal (audit 16 Des 2026). Jangan pakai `! grep` di bawah `bash -e`: baris yang dibalik tidak pernah menghentikan langkah.
- **BAT meminta konfirmasi versi HyperOS** (ketik Y) sebelum menulis, karena HP di FASTBOOT/recovery tidak bisa memberi tahu versi firmware-nya; zip menampilkan versi itu sebelum menulis. Kalau `reboot` gagal, BAT menjelaskan bahwa recovery/stok sudah tertulis dan tidak perlu diulang.
- **Jalur darurat tetap aman.** Tidak pernah wipe data. File `STOK-` dan `2-KEMBALIKAN-STOK.bat` selalu ikut paket ([kembali ke stok](docs/kembali-ke-stok.md)). Ingat loop BCB: `reboot recovery` ke recovery yang rusak terus berulang; jalan keluarnya FASTBOOT. Flash selalu keputusan owner.
- **Pengguna mengunduh dari Releases atau Telegram**, bukan dari tab Actions. Artifact Actions bertahan 90 hari dan, karena repo publik, bisa diunduh siapa pun yang login GitHub; owner boleh menghapusnya setelah mengunduh.
- **Jangan reset pabrik dari recovery.** Di Android 15/16 itu memicu FRP yang tidak bisa dibersihkan tanpa penyiapan awal (owner 30 Okt 2026); yang terbukti menghilangkannya: flash ROM fastboot stok penuh (`clean all`, bukan `and lock`) lalu login akun Google sendiri saat penyiapan. Restore Data cukup lewat Pulihkan; jangan sarankan alat atau langkah melewati FRP.
- **`/data/data` di-bind-mount ke `/data/user/0`** (Android 15+). Wipe yang menghapus `/data/data` merusak restore (patch 0006; OrangeFox `OF_WORKAROUND_BACKUP_BUG`).
- **Di OrangeFox, "Muat" = Mount.** Memasang file lewat **Berkas**. Pasang Image (sama seperti Install Image TWRP) menulis file apa adanya tanpa memeriksanya: 16 Des 2026 image TWRP yang rusak saat diunduh membuat kernel panic (`ZSTD-compressed data is corrupt`); setelah diunduh ulang, Pasang Image → `vendor_boot` berjalan (terbukti di HP). Dokumen menyarankan zip paket (cek sha256) atau mencocokkan sha256 image dulu. Menu yang me-repack recovery atau menulis ke `boot` (Flash OrangeFox saat ini, reflash otomatis, Fix recovery bootloop) tidak dipakai di HP ini.
- **Tema recovery ditimpa lewat `recovery/root/twres`** (sejak v1.6 / ofox-v1.1): TWRP `portrait.xml`, `ui.xml` (bar atas: jam kiri, tengah kosong untuk kamera, sejak v2.1), `splash.xml` ("Maintained by cogan17"), `languages/en.xml`, `id.xml` (setiap teks `{@…}` baru wajib ada di `en.xml`, karena TWRP memuat English dulu; kalau tidak, muncul `E:String resource … not found` merah), OrangeFox `pages/restore.xml` + `languages/en.xml`, `id_ID.xml`, dan sejak ofox-v1.9 `pages/templates/statusbar.xml`, `pages/anywhere.xml`, `pages/customization.xml` (tanpa sensor suhu CPU: sisa ruang, bukan "CPU: °C" kosong) dan `resources/vars.xml` (baterai 30 lebih jauh dari jam kanan) (hanya di branch `orangefox`). Isinya salinan file asli dari image rilis ditambah peringatan kuning pulihkan/hapus backup atau perubahan bertanda `rothko:`. Splash OrangeFox ("Maintained by cogan17") ditambahkan saat build oleh `build-ofox.yml`, bukan lewat salinan. Kalau sumber TWRP/OrangeFox diperbarui, salin ulang file aslinya lalu tambahkan peringatan lagi; jangan biarkan salinan lama menimpa tema baru. File tema TWRP tidak ikut ke `orangefox`: saat merge, `portrait.xml`, `ui.xml`, `splash.xml` dan `id.xml` dihapus, dan `languages/en.xml` memakai versi OrangeFox.
- **Instruksi yang bisa dibaca dua arah: tanya dulu.** Hal berisiko (flash, partisi, rilis) dibicarakan dulu, ringkas dan mudah dipahami orang awam.

## Hemat run workflow

- **Jangan boros Actions.** Jalankan workflow hanya bila sudah yakin hasilnya akan benar: kode sudah dicek lokal (tes, `bash -n`, parse YAML, uji dengan file asli bila bisa).
- **Gagal = investigasi dulu, bukan coba-coba.** Baca log, temukan penyebabnya, perbaiki sekali dengan benar, baru jalankan ulang. Jangan berputar-putar dengan run berulang.
- **Investigasi secukupnya.** Jangan terlalu lama; cari bukti yang menentukan, lalu putuskan.
- **Cepat bukan berarti teledor.** Kerjakan dengan bijaksana.

## Uji di HP

- Owner menguji di HP **hanya build yang akan dirilis**, atau build uji yang sudah disepakati (mis. OrangeFox tahap 1). Kompatibilitas lain dibuktikan di CI.
- Label "diuji di HP" hanya untuk build yang benar-benar diuji owner.
- **Pekerjaan rumah (owner, 21 Des 2026):** memulihkan backup **Penyimpanan Internal** OrangeFox (ofox-v1.9) belum diuji di HP, jadi ditandai **DWYOR** di README (ID+EN), Buku Manual OrangeFox bab 9 dan `CHANGELOG-orangefox`. Setelah owner membuktikannya di HP, hapus ketiga catatan itu.

## Checkpoint

- Bila owner menulis **checkpoint**: hentikan semua pekerjaan saat itu juga, tanpa mengecek apa pun satu per satu.
- Simpan keadaan terakhir ke [`CHECKPOINT.md`](CHECKPOINT.md): apa yang sedang berjalan, apa yang sudah selesai, apa yang tertunda, dan langkah pertama berikutnya. Commit dan push ke `twrp-14.1_a16` lewat PR.
- Sesi berikutnya **mulai dari `CHECKPOINT.md`**, lalu lanjut hanya setelah owner meminta.
