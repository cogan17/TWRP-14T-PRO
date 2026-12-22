# 📥 Install TWRP

[← Back to README](../README.en.md) · <img src="https://flagcdn.com/24x18/id.png" width="22" alt=""> [Bahasa Indonesia](pasang.md)

Install TWRP on the Xiaomi 14T Pro (rothko) with **platform-tools** and the ready-made `.bat` scripts. No commands to type.

> The scripts and their on-screen messages are in Indonesian; the key words are translated below.

---

## What you need

| | |
|---|---|
| 💻 A **Windows** PC | + a good USB cable |
| 📂 **platform-tools** | contains `adb.exe` & `fastboot.exe` |
| 🔓 Bootloader | **unlocked** |
| 🔋 Battery | at least **50%** |

> 📱 **No PC?** If the phone is already rooted, you can install through Kernel Flasher: [Install with Kernel Flasher](pasang-kernel-flasher.en.md).

## Steps

### Pick the package for your region

A first install from a PC uses the package whose name is **exactly** the version in *Settings → About phone* (shown there without `OS`, e.g. `3.0.304.0.WNNMIXM`):

| Region | Package for HyperOS | Status |
|---|---|---|
| Indonesia | `OS3.0.302.0.WNNIDXM` | ✅ Tested on a phone |
| Global | `OS3.0.304.0.WNNMIXM` | Not tested on a phone, **DWYOR** |
| Europe (EEA) | `OS3.0.307.0.WNNEUXM` | Not tested on a phone, **DWYOR** |
| Russia | `OS3.0.303.0.WNNRUXM` | Not tested on a phone, **DWYOR** |
| Turkey | `OS3.0.302.0.WNNTRXM` | Not tested on a phone, **DWYOR** |
| Taiwan | `OS3.0.302.0.WNNTWXM` | Not tested on a phone, **DWYOR** |

Is yours older? Update HyperOS to the version in the table first. Newer? Wait for its package. Never use another region's or version's package from a PC: Android can bootloop.

1. **Download the package** (see [how to download](#how-to-download-the-package) below), then **extract everything** into the `platform-tools` folder (overwrite if asked).
2. Turn the phone off. Hold **Power + Volume Down** until **FASTBOOT** appears.
3. Connect the phone to the PC with the cable.
4. Open the `platform-tools` folder and double-click **`1-PASANG-TWRP.bat`** (*install TWRP*).
5. Follow the on-screen instructions. The script shows the package's HyperOS version; if it matches *Settings → About phone*, type **Y** and press Enter. Wait for **BERHASIL** (*success*) — the phone boots into Android by itself.

> ✅ If you see `HP terdeteksi: rothko` (*phone detected*) and then `BERHASIL`, the install worked.

Next: [how to enter TWRP →](masuk-twrp.en.md)

---

## 🔄 Already have TWRP? Update without FASTBOOT

**From a PC:** [enter TWRP](masuk-twrp.en.md), plug in the cable, then double-click **`5-UPDATE-LEWAT-TWRP.bat`** (*update via TWRP*) from the package (extracted into `platform-tools` as usual). The script checks the file and the phone, writes TWRP, then reads back what it wrote.

**Without a PC — easiest (zip, since v1.4):**

1. On the phone, open **[Releases](https://github.com/cogan17/TWRP-14T-PRO/releases)** (or [Telegram](https://t.me/coganTWRP)) → download **`PAKET-TWRP-rothko-<version>.zip`**. Since **v2.3** this zip fits every **stock** HyperOS version; anything but the version in the release title is **DWYOR** (at your own risk).
2. [Enter TWRP](masuk-twrp.en.md) → unlock with your [pattern](enkripsi-dan-pola.en.md).
3. **Install** → open the `Download` folder → pick that zip → swipe. **No unzipping**, no partition to choose.
4. The zip checks the phone and the file, backs up a stock `vendor_boot` to `/sdcard/STOK-14TPro` (if it is still stock), installs TWRP on top of the phone's own Android part, then reads it back. If anything doesn't match, **nothing is written**.
5. **Reboot → Recovery.**

> ⚠️ Download only from **Releases** or **Telegram**, not from the *Actions* tab (the *artifact* files there are not for installing). Zips from **v1.3 and older** can't be flashed in TWRP (*Invalid zip file format*) — use Install Image below.

> 💡 **Just flashed a stock ROM in TWRP?** Flash this zip too **before rebooting**. It installs TWRP into the slot the new ROM will use.

**Without a PC — Install Image** (only if your HyperOS version is exactly the one in the file name):

1. Download **`TWRP-rothko-<version>.img`** from [Releases](https://github.com/cogan17/TWRP-14T-PRO/releases) or [Telegram](https://t.me/coganTWRP).
2. In TWRP: **Install** → **Install Image** button → open the `Download` folder → pick `TWRP-rothko-<version>.img` (**not** `STOK-…`).
3. Choose **vendor_boot** → swipe to flash.
4. **Reboot → Recovery.** Recent builds include `/BUILD-INFO.txt` (see *Advanced → File Manager*) with the build date.

> ⚠️ You must choose **vendor_boot** — **not** boot / init_boot. Wrong partition = bootloop.

> 💡 Also download **`STOK-vendor_boot-<version>.img`** (*stock*) and keep it on the phone. If Android won't start but TWRP still opens, flash the STOK file the same way. If TWRP won't open either → use a PC ([Back to stock](kembali-ke-stok.en.md)).

---

## How to download the package

1. Open **[Releases](https://github.com/cogan17/TWRP-14T-PRO/releases)**. Every version has its own pre-release, e.g. `v2.2 · OS3.0.302.0.WNNIDXM` (TWRP) or `OrangeFox ofox-v1.7 · …`.
2. Pick the newest version whose firmware **matches** your HyperOS.
3. Download **`PAKET-TWRP-rothko-...zip`** (*package*, ~88 MB) — for installing from a PC, or flash it straight in TWRP (v1.4+). The same release also has `TWRP-rothko-…img` and `STOK-vendor_boot-…img`.

> The same packages are also shared in the [Telegram](https://t.me/coganTWRP) group. Older versions stay on Releases as an archive.

## What's in the package

| File | Purpose |
|---|---|
| `TWRP-rothko-*.img` | TWRP image |
| `STOK-vendor_boot-*.img` | Stock backup (to go back to the original) |
| `1-PASANG-TWRP.bat` | Install TWRP |
| `2-KEMBALIKAN-STOK.bat` | [Back to stock](kembali-ke-stok.en.md) |
| `3-AMBIL-LOG.bat` / `4-LOG-BOOTLOOP.bat` | [Collect logs](masalah-dan-log.en.md) |
| `5-UPDATE-LEWAT-TWRP.bat` | Update TWRP from a PC while the phone is in TWRP |
| `twrp-update.sh` | Used automatically by script 5 |
| `PANDUAN-TWRP.html` | Offline guide (Indonesian) |

## ⚠️ Important

- Install **only** files made for **rothko (14T Pro)** — never from another phone.
- `1-PASANG-TWRP.bat` uses a plain `fastboot reboot` (not `reboot recovery`) on purpose — see [why](../arsip/developer.en.md#8-entering-recovery).
