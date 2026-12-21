<h1 align="center">TWRP · Xiaomi 14T Pro</h1>

<p align="center">
  <img src="https://files.catbox.moe/66e3dq.png" alt="TWRP + Xiaomi" width="220"/>
</p>

<p align="center">
  <code>rothko</code> &nbsp;·&nbsp; HyperOS &nbsp;·&nbsp; Android 16
</p>

<p align="center">
  <b><img src="https://flagcdn.com/24x18/id.png" width="22" alt=""> Bahasa Indonesia</b> &nbsp;·&nbsp; <a href="README.en.md"><img src="https://flagcdn.com/24x18/gb.png" width="22" alt=""> English</a>
</p>

<p align="center">
  <a href="https://github.com/cogan17/TWRP-14T-PRO/releases/tag/v2.2"><b>⬇️ Unduh TWRP</b></a>
  &nbsp;·&nbsp;
  <a href="https://github.com/cogan17/TWRP-14T-PRO/releases/tag/ofox-v1.9"><b>🦊 Unduh OrangeFox</b></a>
  &nbsp;·&nbsp;
  <a href="docs/pasang.md"><b>📖 Panduan</b></a>
  &nbsp;·&nbsp;
  <a href="CHANGELOG.md"><b>📝 Catatan Rilis</b></a>
</p>

<p align="center">
  <b>💬 Komunitas:</b> <a href="https://t.me/coganTWRP"><b>Telegram</b></a> · <a href="https://www.facebook.com/groups/2221961848351895/"><b>Facebook</b></a>
</p>

> [!CAUTION]
> **Kenali risikonya sebelum menggunakan recovery.** Kesalahan saat flashing, wipe, atau restore dapat menyebabkan kehilangan data hingga perangkat tidak dapat digunakan. Simpan cadangan data penting di luar perangkat dan pelajari [cara kembali ke stok](docs/kembali-ke-stok.md). Keputusan menjalankan setiap tindakan di TWRP ada di tanganmu; maintainer/developer tidak menanggung kerusakan atau kehilangan data yang timbul.
>
> **JIKA KALIAN TIDAK SUKA DENGAN KARYA ORANG LAIN TIDAK PERLU MENGEJEK APALAGI MENGHINA, HARGAI SATU SAMA LAIN!**

> [!IMPORTANT]
> **DWYOR — Do With Your Own Risk:** di OrangeFox (sejak ofox-v1.9), **memulihkan (restore) backup Penyimpanan Internal belum diuji di HP**. Memulihkannya menulis ulang file foto, Download, dan lainnya di HP. Kalau tetap mau memulihkan, simpan juga salinan file penting di PC dan pastikan **Lewati penghapusan saat memulihkan Penyimpanan** di pengaturan cadangan menyala ([Buku Manual OrangeFox bab 9](docs/orangefox/buku-manual.md#backup-penyimpanan-internal-sejak-ofox-v19)).

> [!WARNING]
> **Hanya untuk ROM stok HyperOS `OS3.0.302.0.WNNIDXM` (v1.8–v1.9 dan ofox-v1.2–v1.3) atau `OS3.0.301.0.WNNIDXM` (v1.7 dan ofox-v1.1).** Di *Setelan → Tentang ponsel* tertulis mis. `3.0.302.0.WNNIDXM`, kadang dengan akhiran seperti `.C07`. Versi lain dan **custom ROM** (mis. ROM berbasis ROM Vietnam) **tidak didukung**.
>
> Image TWRP/OrangeFox di sini **bukan image generik** seperti `boot.img` GKI. Selain recovery, `vendor_boot` berisi modul dan file boot Android yang disalin **persis** dari ROM stok versi itu. Di ROM atau versi lain, recovery mungkin tetap terbuka, tapi Android bisa **bootloop**.
>
> Versi firmware selalu tertulis di judul tiap rilis — samakan dengan HP-mu. Terlanjur memasang di ROM lain? Kembalikan `vendor_boot` dari backup ROM-mu sendiri; file `STOK-…` di paket hanya cocok untuk firmware yang tertulis di namanya.

> [!TIP]
> Sudah tersedia kernel patch yang terintegrasi dengan **SUSFS** dan beberapa fitur lainnya. [Cek di sini](https://github.com/cogan17/Cogan-Kernel).

---

### 📖 Panduan Pengguna

|   |   |
|---|---|
| 📥 **[Pasang / Update TWRP](docs/pasang.md)** | Lewat PC (`.bat`) atau langsung dari TWRP |
| 🔑 **[Masuk TWRP](docs/masuk-twrp.md)** | Tombol atau Termux |
| 🧭 **[Tur Menu TWRP](docs/menu-twrp.md)** | Fungsi tiap menu, mana yang berbahaya |
| 💾 **[Backup](docs/backup.md)** | Data & partisi penting |
| 🔄 **[Update HyperOS](docs/update-hos.md)** | Update tanpa kehilangan data |
| 🪄 **[Root & Kernel](docs/root-dan-kernel.md)** | Pasang kernel/root, pulih dari bootloop |
| ↩️ **[Kembali ke Stok](docs/kembali-ke-stok.md)** | Batalkan TWRP / perbaiki bootloop |
| 🔐 **[Enkripsi & Pola](docs/enkripsi-dan-pola.md)** | Buka data terkunci |
| 🔁 **[Reset & FRP](docs/reset-dan-frp.md)** | Kenapa jangan reset pabrik dari TWRP |
| 🩺 **[Masalah & Log](docs/masalah-dan-log.md)** | Kalau ada kendala |
| ❓ **[Tanya-Jawab](docs/tanya-jawab.md)** | Pertanyaan yang sering muncul |

### 🦊 OrangeFox

Varian kedua untuk HP ini: OrangeFox dengan tampilan baru, file manager lengkap, dan manajemen modul KernelSU. Bisa dipasang bergantian dengan TWRP. **[Panduan OrangeFox →](docs/orangefox/README.md)** · **[📘 Buku Manual →](docs/orangefox/buku-manual.md)**

---

<details>
<summary>📱 <b>Spesifikasi perangkat</b></summary>

| Item | Detail |
|---|---|
| Chipset | MediaTek Dimensity 9300+ |
| CPU | 4× Cortex-X4 hingga 3,4 GHz |
| GPU | Immortalis-G720 MC12 |
| RAM | 12 / 16 GB |
| Layar | 1220 × 2712 |
| Rilis | September 2024 (Android 14) |

</details>

<details>
<summary>✨ <b>Yang sudah bekerja</b></summary>

- ✅ Boot ke recovery (fragmen platform + recovery)
- ✅ Layar sentuh
- ✅ Dekripsi metadata + FBE dengan **pola** (Gatekeeper)
- ✅ Ganti pola → otomatis ikut
- ✅ Second Space (user 999) dikenali
- ✅ Backup / restore, fastbootd, MTP

</details>

---

<p align="center">
  Maintainer <b>Cogan17</b> &nbsp;·&nbsp; tree asal <a href="https://github.com/JonesqPacMan/android_device_xiaomi_rothko_twrp"><b>JonesqPacMan</b></a> &nbsp;·&nbsp; <b>TeamWin Recovery Project</b>
  <br><a href="docs/keaslian-dan-kredit.md">🔏 Keaslian & kredit lengkap</a>
</p>
