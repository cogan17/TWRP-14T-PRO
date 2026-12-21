# 🔏 Keaslian & Kredit

[← Kembali ke README](../README.md) · <img src="https://flagcdn.com/24x18/gb.png" width="22" alt=""> [English](keaslian-dan-kredit.en.md)

TWRP dan OrangeFox rothko di repo ini dibangun dan dirilis otomatis oleh GitHub Actions dari **[cogan17/TWRP-14T-PRO](https://github.com/cogan17/TWRP-14T-PRO)**. Paket rilis (zip) dan image TWRP/OrangeFox-nya **ditandatangani secara digital**, jadi siapa pun bisa membuktikan asal-usulnya. (`STOK-vendor_boot` tidak ikut ditandatangani — itu file asli Xiaomi, bukan buatan repo ini.)

> Yang dibuktikan adalah **build/port TWRP dan OrangeFox untuk rothko** ini dibuat dan dirilis dari repo cogan17. TWRP sendiri adalah karya TeamWin, OrangeFox karya OrangeFox Recovery Project, beserta para kontributor di [Kredit](#-kredit).

---

## Cara cek keaslian

1. **Halaman bukti:** **[github.com/cogan17/TWRP-14T-PRO/attestations](https://github.com/cogan17/TWRP-14T-PRO/attestations)** — daftar file yang ditandatangani beserta sidik jarinya (sha256).
2. **Lewat GitHub CLI:**
   ```
   gh attestation verify <file> --repo cogan17/TWRP-14T-PRO
   ```
   Hanya file resmi dari repo ini yang lolos.
3. **Di HP** (TWRP → *Advanced → Terminal*; OrangeFox → *Pilihan → Lainnya → Terminal*):
   - `cat /BUILD-INFO.txt` — repo asal, commit, dan tanggal build.
   - Bandingkan isi partisi dengan sha256 file `.img` yang tertulis di catatan rilisnya di [Releases](https://github.com/cogan17/TWRP-14T-PRO/releases) atau diumumkan di [Telegram](https://t.me/coganTWRP):
     ```
     head -c 67108864 /dev/block/by-name/vendor_boot$(getprop ro.boot.slot_suffix) | sha256sum
     ```
     (`67108864` = ukuran file `.img` dalam byte.)

## Apa yang dibuktikan — dan tidak

| Kalau ada yang… | Hasilnya |
|---|---|
| menyebar ulang file rilis lalu mengaku buatannya | ✅ terbantah — sidik jarinya cocok dengan tanda tangan repo ini |
| mengubah file sedikit (mis. nama di `BUILD-INFO.txt`) | ✅ ketahuan — jadi file lain, tidak lolos verifikasi atas nama repo ini |
| fork repo lalu build sendiri | ✅ tanda tangan mereka menyebut **repo mereka**; riwayat commit bertanggal di repo ini membuktikan siapa yang lebih dulu |
| menyalin kodenya | tidak dicegah (proyek terbuka) — tapi asal-usulnya tetap bisa dibuktikan |

`BUILD-INFO.txt` hanyalah cap yang bisa diedit siapa saja; **tanda tangan digital** itulah buktinya.

---

## 🙏 Kredit

| Siapa | Kontribusi |
|---|---|
| **[JonesqPacMan](https://github.com/JonesqPacMan)** | Device tree asal rothko: [android_device_xiaomi_rothko_twrp](https://github.com/JonesqPacMan/android_device_xiaomi_rothko_twrp) ("Initial Release", 21 Sep 2025). Repo ini melanjutkan langsung dari commit terakhirnya (`b246a04`). Tree yang sama dipakai **TWRP dan OrangeFox** |
| **Cogan17** | Maintainer: port ke HyperOS 3 / Android 16, dekripsi pola (Gatekeeper), vendor_boot dua-fragmen, sinkron firmware, paket & skrip end user, CI dan rilis; port **OrangeFox** (build `fox_16.0`, patch vold Weaver→Gatekeeper, paket pasang/kembali) |
| **[QCerberusQ](https://github.com/QCerberusQ)** (Furkan Enes) | Perangkat cadangan USB OTG (`/dev/block/sdd`) untuk flashdisk tanpa tabel partisi, dari tree [OFRP-android_device_xiaomi_rothko](https://github.com/QCerberusQ/OFRP-android_device_xiaomi_rothko); dipakai di **OrangeFox** sejak ofox-v1.8 |
| **[TeamWin Recovery Project](https://twrp.me)** | TWRP itu sendiri — juga dasar OrangeFox |
| **[OrangeFox Recovery Project](https://gitlab.com/OrangeFox)** | OrangeFox itu sendiri: kode recovery, tema, manifest `fox_16.0`, `foxcli`. Tim inti menurut halaman *Tentang* di OrangeFox: **DarthJabba9**, **MrYacha**, **fordownloads** |
| **[minimal-manifest-twrp](https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp)** | Manifest sumber build TWRP |
| **AOSP (Google) & LineageOS** | Kode platform Android yang ikut dibangun |
| **phhusson** | `vendor_lptools` |
| **[ssut / payload-dumper-go](https://github.com/ssut/payload-dumper-go)** | Mengekstrak firmware resmi di workflow |
| **[XiaomiFirmwareUpdater](https://github.com/XiaomiFirmwareUpdater)** | Katalog ROM resmi |
| **Xiaomi & MediaTek** | Firmware, modul kernel, dan blob vendor — diambil dari ROM resmi, hak milik masing-masing |

Mau memakai tree ini untuk repo-mu? Silakan — cantumkan kredit di atas, dan baca [catatan teknis](../arsip/developer.md) dulu.
