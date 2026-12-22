# 📥 Pasang TWRP

[← Kembali ke README](../README.md) · <img src="https://flagcdn.com/24x18/gb.png" width="22" alt=""> [English](pasang.en.md)

Memasang TWRP ke Xiaomi 14T Pro (rothko) lewat **platform-tools** dan skrip `.bat` yang sudah disediakan. Tidak perlu mengetik perintah manual.

---

## Yang perlu disiapkan

| | |
|---|---|
| 💻 Komputer **Windows** | + kabel USB yang bagus |
| 📂 **platform-tools** | berisi `adb.exe` & `fastboot.exe` |
| 🔓 Bootloader | sudah **ter-unlock** |
| 🔋 Baterai | minimal **50%** |

> 📱 **Tanpa PC?** Kalau HP sudah root, bisa pasang lewat Kernel Flasher: [Pasang lewat Kernel Flasher](pasang-kernel-flasher.md).

## Langkah

### Pilih paket sesuai region

Pemasangan pertama lewat PC memakai paket yang namanya **sama persis** dengan versi di *Setelan → Tentang ponsel* (tertulis tanpa `OS`, mis. `3.0.304.0.WNNMIXM`):

| Region | Paket untuk HyperOS | Status |
|---|---|---|
| Indonesia | `OS3.0.302.0.WNNIDXM` | ✅ Diuji di HP |
| Global | `OS3.0.304.0.WNNMIXM` | Belum diuji di HP, **DWYOR** |
| Eropa (EEA) | `OS3.0.307.0.WNNEUXM` | Belum diuji di HP, **DWYOR** |
| Rusia | `OS3.0.303.0.WNNRUXM` | Belum diuji di HP, **DWYOR** |
| Turki | `OS3.0.302.0.WNNTRXM` | Belum diuji di HP, **DWYOR** |
| Taiwan | `OS3.0.302.0.WNNTWXM` | Belum diuji di HP, **DWYOR** |

Versimu lebih lama? Update HyperOS dulu ke versi di tabel. Lebih baru? Tunggu paketnya. Jangan memakai paket region atau versi lain lewat PC: Android bisa bootloop.

1. **Unduh paket** TWRP (lihat [cara unduh](#cara-unduh-paket) di bawah), lalu **ekstrak semua isinya** ke dalam folder `platform-tools` (timpa kalau ada yang sama).
2. Matikan HP. Tahan **Power + Volume Bawah** sampai muncul tulisan **FASTBOOT**.
3. Sambungkan HP ke komputer dengan kabel.
4. Buka folder `platform-tools`, klik dua kali **`1-PASANG-TWRP.bat`**.
5. Ikuti petunjuk di layar. Skrip menampilkan versi HyperOS paket; kalau sama dengan *Setelan → Tentang ponsel*, ketik **Y** lalu Enter. Tunggu sampai tertulis **BERHASIL** — HP menyala sendiri ke Android.

> ✅ Kalau muncul `HP terdeteksi: rothko` lalu `BERHASIL`, pemasangan sukses.

Lanjut: [cara masuk TWRP →](masuk-twrp.md)

---

## 🔄 Sudah punya TWRP? Update tanpa FASTBOOT

**Lewat PC:** [masuk TWRP](masuk-twrp.md), colok kabel, lalu klik dua kali **`5-UPDATE-LEWAT-TWRP.bat`** dari paket (ekstrak ke folder `platform-tools` seperti biasa). Skrip mengecek file & HP, menulis TWRP, lalu memeriksa ulang hasil tulisannya.

**Tanpa PC — cara termudah (zip, sejak v1.4):**

1. Di HP, buka **[Releases](https://github.com/cogan17/TWRP-14T-PRO/releases)** (atau [Telegram](https://t.me/coganTWRP)) → unduh **`PAKET-TWRP-rothko-<versi>.zip`**. Sejak **v2.3** zip ini untuk semua versi HyperOS **stok**; versi selain yang tertulis di judul rilis **DWYOR**.
2. [Masuk TWRP](masuk-twrp.md) → buka kunci dengan [pola](enkripsi-dan-pola.md).
3. **Install** → buka folder `Download` → pilih zip itu → geser. **Tidak perlu diekstrak**, tidak perlu memilih partisi.
4. Zip mengecek HP & file, mencadangkan `vendor_boot` stok ke `/sdcard/STOK-14TPro` (kalau masih stok), memasang TWRP di atas bagian Android milik HP sendiri, lalu memeriksa ulang. Kalau ada yang tidak cocok, **tidak ada yang ditulis**.
5. **Reboot → Recovery.**

> ⚠️ Unduh hanya dari **Releases** atau **Telegram**, jangan dari tab *Actions* (file *artifact* di sana bukan untuk dipasang). Zip **v1.3 ke bawah** belum bisa di-flash di TWRP (muncul *Invalid zip file format*) — pakai cara Install Image di bawah.

> 💡 **Baru flash ROM stok di TWRP?** Flash zip ini juga **sebelum reboot**. Zip memasang TWRP ke slot yang akan dipakai ROM baru.

**Tanpa PC — cara Install Image** (hanya kalau versi HyperOS-mu sama persis dengan nama file):

1. Unduh **`TWRP-rothko-<versi>.img`** dari [Releases](https://github.com/cogan17/TWRP-14T-PRO/releases) atau [Telegram](https://t.me/coganTWRP).
2. Di TWRP: **Install** → tombol **Install Image** → buka folder `Download` → pilih `TWRP-rothko-<versi>.img` (**bukan** `STOK-…`).
3. Pilih **vendor_boot** → geser untuk flash.
4. **Reboot → Recovery.** Build terbaru punya file `/BUILD-INFO.txt` (lihat lewat *Advanced → File Manager*) berisi tanggal build-nya.

> ⚠️ Wajib pilih **vendor_boot** — **jangan** boot / init_boot. Salah partisi = bootloop.

> 💡 Unduh juga **`STOK-vendor_boot-<versi>.img`** dan simpan di HP. Kalau Android tidak mau menyala tapi TWRP masih bisa dibuka, flash file STOK dengan cara yang sama. Kalau TWRP juga tidak bisa dibuka → pakai PC ([Kembali ke stok](kembali-ke-stok.md)).

---

## Cara unduh paket

1. Buka **[Releases](https://github.com/cogan17/TWRP-14T-PRO/releases)**. Setiap versi punya pre-release sendiri, mis. `v2.2 · OS3.0.302.0.WNNIDXM` (TWRP) atau `OrangeFox ofox-v1.7 · …`.
2. Pilih versi terbaru yang firmware-nya **sama** dengan HyperOS-mu.
3. Unduh **`PAKET-TWRP-rothko-...zip`** (~88 MB) — untuk pasang lewat PC, atau di-flash langsung di TWRP (v1.4+). Di rilis yang sama ada juga `TWRP-rothko-…img` dan `STOK-vendor_boot-…img`.

> Paket yang sama juga dibagikan di grup [Telegram](https://t.me/coganTWRP). Versi lama tetap tersedia di Releases sebagai arsip.

## Isi paket

| File | Fungsi |
|---|---|
| `TWRP-rothko-*.img` | Image TWRP |
| `STOK-vendor_boot-*.img` | Cadangan stok (untuk kembali ke semula) |
| `1-PASANG-TWRP.bat` | Pasang TWRP |
| `2-KEMBALIKAN-STOK.bat` | [Kembali ke stok](kembali-ke-stok.md) |
| `3-AMBIL-LOG.bat` / `4-LOG-BOOTLOOP.bat` | [Ambil log](masalah-dan-log.md) |
| `5-UPDATE-LEWAT-TWRP.bat` | Update TWRP dari PC saat HP sudah di TWRP |
| `twrp-update.sh` | Dipakai otomatis oleh skrip 5 |
| `PANDUAN-TWRP.html` | Panduan offline |

## ⚠️ Penting

- Pasang **hanya** file untuk **rothko (14T Pro)** — jangan dari HP lain.
- `1-PASANG-TWRP.bat` memakai `fastboot reboot` biasa (bukan `reboot recovery`) — ini disengaja, lihat [kenapa](../arsip/developer.md#8-masuk-recovery).
