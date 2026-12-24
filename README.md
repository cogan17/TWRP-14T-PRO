<h1 align="center">TWRP · Xiaomi 14T Pro</h1>

<p align="center">
  <img src="https://raw.githubusercontent.com/cogan17/TWRP-14T-PRO/twrp-14.1_a16/recovery/root/twres/images/cogan17.png" alt="Cogan17" width="160"/>
</p>

<p align="center">
  <code>rothko</code> &nbsp;·&nbsp; HyperOS &nbsp;·&nbsp; Android 16
</p>

<p align="center">
  <b><img src="https://flagcdn.com/24x18/id.png" width="22" alt=""> Bahasa Indonesia</b> &nbsp;·&nbsp; <a href="README.en.md"><img src="https://flagcdn.com/24x18/gb.png" width="22" alt=""> English</a>
</p>

<table align="center">
<tr>
  <td valign="top"><details><summary><b>Unduh</b></summary>
    <a href="https://github.com/cogan17/TWRP-14T-PRO/releases/tag/v2.2"><b>🔵&nbsp;TWRP</b></a><br>
    <a href="https://github.com/cogan17/TWRP-14T-PRO/releases/tag/ofox-v1.9"><b>🦊&nbsp;OrangeFox</b></a><br>
    <a href="https://github.com/cogan17/TWRP-14T-PRO/releases/tag/v2.3"><b>🧪&nbsp;Beta&nbsp;TWRP</b></a><br>
    <a href="https://github.com/cogan17/TWRP-14T-PRO/releases/tag/ofox-v1.10"><b>🧪&nbsp;Beta&nbsp;OFOX</b></a>
  </details></td>
  <td valign="top"><a href="docs/pasang.md"><b>📖&nbsp;Panduan</b></a></td>
  <td valign="top"><a href="CHANGELOG.md"><b>📝&nbsp;Catatan Rilis</b></a></td>
</tr>
</table>

<p align="center">
  <b>💬 Komunitas:</b> <a href="https://t.me/coganTWRP"><b>Telegram</b></a> · <a href="https://www.facebook.com/groups/2221961848351895/"><b>Facebook</b></a>
</p>

> [!WARNING]
> **Hanya untuk ROM stok HyperOS.** Zip paket yang di-flash dari **TWRP/OrangeFox** bisa untuk semua versi (sejak v2.3 dan ofox-v1.10; selain versi di judul rilis: **DWYOR**). File **`.bat` dan `.img`** hanya untuk versi yang **sama persis** dengan nama paketnya; tersedia untuk [Indonesia dan 5 region lain](docs/pasang.md#pilih-paket-sesuai-region) (mis. `OS3.0.302.0.WNNIDXM`; di *Setelan → Tentang ponsel* tertulis `3.0.302.0.WNNIDXM`, kadang dengan akhiran seperti `.C07`). Salah versi atau **custom ROM** bisa **bootloop**. [Kenapa?](docs/tanya-jawab.md#unduh-dan-pasang) · [Kembali ke stok](docs/kembali-ke-stok.md)

> [!CAUTION]
> **Kenali risikonya.** Salah flash, wipe, atau restore bisa menghilangkan data hingga HP tidak bisa dipakai. Simpan cadangan penting di luar HP. Setiap tindakan di recovery adalah keputusanmu; maintainer/developer tidak menanggung kerusakan atau kehilangan data.
>
> **JIKA KALIAN TIDAK SUKA DENGAN KARYA ORANG LAIN TIDAK PERLU MENGEJEK APALAGI MENGHINA, HARGAI SATU SAMA LAIN!**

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

⚠️ **DWYOR:** memulihkan (restore) backup **Penyimpanan Internal** (sejak ofox-v1.9) belum diuji di HP. Simpan juga salinan file penting di PC ([Buku Manual bab 9](docs/orangefox/buku-manual.md#backup-penyimpanan-internal-sejak-ofox-v19)).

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

<p align="center">
  🧩 Kernel dengan <b>SUSFS</b> dan fitur lainnya untuk HP ini: <a href="https://github.com/cogan17/Cogan-Kernel"><b>Cogan-Kernel</b></a>
</p>

---

<p align="center">
  Maintainer <b>Cogan17</b> &nbsp;·&nbsp; tree asal <a href="https://github.com/JonesqPacMan/android_device_xiaomi_rothko_twrp"><b>JonesqPacMan</b></a> &nbsp;·&nbsp; <b>TeamWin Recovery Project</b>
  <br><a href="docs/keaslian-dan-kredit.md">🔏 Keaslian & kredit lengkap</a>
</p>
