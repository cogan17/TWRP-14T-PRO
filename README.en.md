<h1 align="center">TWRP · Xiaomi 14T Pro</h1>

<p align="center">
  <img src="https://raw.githubusercontent.com/cogan17/TWRP-14T-PRO/twrp-14.1_a16/recovery/root/twres/images/cogan17.png" alt="Cogan17" width="160"/>
</p>

<p align="center">
  <code>rothko</code> &nbsp;·&nbsp; HyperOS &nbsp;·&nbsp; Android 16
</p>

<p align="center">
  <a href="README.md"><img src="https://flagcdn.com/24x18/id.png" width="22" alt=""> Bahasa Indonesia</a> &nbsp;·&nbsp; <b><img src="https://flagcdn.com/24x18/gb.png" width="22" alt=""> English</b>
</p>

<table align="center">
<tr>
  <td valign="top"><details><summary><b>Download</b></summary>
    <a href="https://github.com/cogan17/TWRP-14T-PRO/releases/tag/v2.2"><b>🔵&nbsp;TWRP</b></a><br>
    <a href="https://github.com/cogan17/TWRP-14T-PRO/releases/tag/ofox-v1.9"><b>🦊&nbsp;OrangeFox</b></a><br>
    <a href="https://github.com/cogan17/TWRP-14T-PRO/releases/tag/v2.3"><b>🧪&nbsp;Beta&nbsp;TWRP</b></a><br>
    <a href="https://github.com/cogan17/TWRP-14T-PRO/releases/tag/ofox-v1.10"><b>🧪&nbsp;Beta&nbsp;OFOX</b></a>
  </details></td>
  <td valign="top"><a href="docs/pasang.en.md"><b>📖&nbsp;Guide</b></a></td>
  <td valign="top"><a href="CHANGELOG.en.md"><b>📝&nbsp;Release Notes</b></a></td>
</tr>
</table>

<p align="center">
  <b>💬 Community:</b> <a href="https://t.me/coganTWRP"><b>Telegram</b></a> · <a href="https://www.facebook.com/groups/2221961848351895/"><b>Facebook</b></a>
</p>

> [!WARNING]
> **Stock HyperOS only.** The package zip flashed from **TWRP/OrangeFox** works on every version (since v2.3 and ofox-v1.10; anything but the version in the release title is **DWYOR**, at your own risk). The **`.bat` files and the `.img`** are only for **exactly** the version in the package name; there are packages for [Indonesia and 5 more regions](docs/pasang.en.md#pick-the-package-for-your-region) (e.g. `OS3.0.302.0.WNNIDXM`; *Settings → About phone* shows `3.0.302.0.WNNIDXM`, sometimes with a suffix such as `.C07`). The wrong version or a **custom ROM** can **bootloop**. [Why?](docs/tanya-jawab.en.md#download-and-install) · [Return to stock](docs/kembali-ke-stok.en.md)

> [!CAUTION]
> **Know the risks.** A wrong flash, wipe or restore can lose data or leave the phone unusable. Keep important backups off the phone. Every action in recovery is your decision; the maintainer/developer accepts no responsibility for damage or data loss.
>
> **IF YOU DON'T LIKE SOMEONE ELSE'S WORK, THERE IS NO NEED TO MOCK IT, LET ALONE INSULT IT. RESPECT EACH OTHER!**

---

### 📖 User Guide

|   |   |
|---|---|
| 📥 **[Install / Update TWRP](docs/pasang.en.md)** | From a PC (`.bat`) or straight from TWRP |
| 🔑 **[Enter TWRP](docs/masuk-twrp.en.md)** | Buttons or Termux |
| 🧭 **[TWRP Menu Tour](docs/menu-twrp.en.md)** | What each menu does, which are dangerous |
| 💾 **[Backup](docs/backup.en.md)** | Data & key partitions |
| 🔄 **[Update HyperOS](docs/update-hos.en.md)** | Update without losing data |
| 🪄 **[Root & Kernel](docs/root-dan-kernel.en.md)** | Install a kernel/root, recover from a bootloop |
| ↩️ **[Back to Stock](docs/kembali-ke-stok.en.md)** | Undo TWRP / fix bootloop |
| 🔐 **[Encryption & Pattern](docs/enkripsi-dan-pola.en.md)** | Unlock encrypted data |
| 🔁 **[Reset & FRP](docs/reset-dan-frp.en.md)** | Why not to factory reset from TWRP |
| 🩺 **[Issues & Logs](docs/masalah-dan-log.en.md)** | When something goes wrong |
| ❓ **[FAQ](docs/tanya-jawab.en.md)** | Common questions |

### 🦊 OrangeFox

A second recovery for this phone: OrangeFox, with a new look, a full file manager and KernelSU module management. It can be swapped with TWRP at any time. **[OrangeFox guide →](docs/orangefox/README.en.md)** · **[📘 Complete Manual →](docs/orangefox/buku-manual.en.md)**

⚠️ **DWYOR:** restoring an **Internal Storage** backup (from ofox-v1.9) hasn't been tested on a phone yet. Keep a copy of important files on a PC too ([Manual chapter 9](docs/orangefox/buku-manual.en.md#internal-storage-backup-from-ofox-v19)).

---

<details>
<summary>📱 <b>Device specifications</b></summary>

| Item | Detail |
|---|---|
| Chipset | MediaTek Dimensity 9300+ |
| CPU | 4× Cortex-X4 up to 3.4 GHz |
| GPU | Immortalis-G720 MC12 |
| RAM | 12 / 16 GB |
| Display | 1220 × 2712 |
| Released | September 2024 (Android 14) |

</details>

<details>
<summary>✨ <b>What works</b></summary>

- ✅ Boot to recovery (platform + recovery fragments)
- ✅ Touchscreen
- ✅ Metadata + FBE decryption with the **pattern** (Gatekeeper)
- ✅ Change the pattern → follows automatically
- ✅ Second Space (user 999) recognized
- ✅ Backup / restore, fastbootd, MTP

</details>

<p align="center">
  🧩 A kernel with <b>SUSFS</b> and more for this phone: <a href="https://github.com/cogan17/Cogan-Kernel"><b>Cogan-Kernel</b></a>
</p>

---

<p align="center">
  Maintainer <b>Cogan17</b> &nbsp;·&nbsp; original tree <a href="https://github.com/JonesqPacMan/android_device_xiaomi_rothko_twrp"><b>JonesqPacMan</b></a> &nbsp;·&nbsp; <b>TeamWin Recovery Project</b>
  <br><a href="docs/keaslian-dan-kredit.en.md">🔏 Authenticity & full credits</a>
</p>
