# 📝 Release Notes — OrangeFox

[← OrangeFox guide](docs/orangefox/README.en.md) · <img src="https://flagcdn.com/24x18/id.png" width="22" alt=""> [Bahasa Indonesia](CHANGELOG-orangefox.md)

The top version = the latest one. Every version's package is on [Releases](https://github.com/cogan17/TWRP-14T-PRO/releases) (tags `ofox-…`) and is also shared on [Telegram](https://t.me/coganTWRP). TWRP release notes: [CHANGELOG.en.md](CHANGELOG.en.md).

## ofox-v1.10 — 22 Dec 2026

### ✨ What's new
- **Packages for 5 more regions:** Global, Europe (EEA), Russia, Turkey and Taiwan, next to Indonesia. Each one carries that region's own stock `vendor_boot`, so it can be installed for the first time from a PC, without a recovery. ⚠️ **DWYOR** (at your own risk): only the Indonesian package is tested on a phone.
- **The package zip is now universal** for every **stock** HyperOS version of the Xiaomi 14T Pro (rothko). It replaces only the recovery part; the Android part (kernel modules) comes from the phone's own `vendor_boot`. ⚠️ Tested on OS3.0.302.0.WNNIDXM; other versions are **DWYOR** (at your own risk), including unlocking encryption with a pattern or PIN. Custom ROMs aren't supported.
- **OrangeFox stays after you flash a stock ROM in OrangeFox:** it installs itself into the new ROM's slot, on top of that ROM's own Android part. Updates from HyperOS **Settings** don't go through recovery, so after those OrangeFox still has to be installed again. ⚠️ Not tested on a phone yet, **DWYOR**.
- **Automatic stock backup:** if `vendor_boot` is still stock, a copy is saved to `/sdcard/STOK-14TPro` first. If storage is still locked, the install stops without writing anything.
- An **About Us** page with the Cogan17 emblem: *Settings → About Us*.

### 🔧 What's fixed
- **About** page in Indonesian: `& amp;` now shows as `&`.
- The `.bat` files and the `.img` are still **only for the HyperOS version in the package name**: in FASTBOOT a PC can't read the phone's `vendor_boot`.

## ofox-v1.9 — 21 Dec 2026

### ✨ What's new
- **Internal Storage backup:** **New Backup** now lists **Internal Storage** (all of `/sdcard`: Download, DCIM, WhatsApp, `Android/media` and the rest, for the main user). Save it to a **USB OTG drive**; OrangeFox refuses to store it on internal storage itself. Restoring it doesn't delete files already on the phone. ⚠️ **DWYOR:** restoring this backup hasn't been tested on a phone yet; keep a copy of important files on a PC too.

### 🔧 What's fixed
- Status bar: the **empty "CPU: °C"** now shows free storage instead. This phone's recovery has no CPU temperature sensor (only battery and charger), so the number never appeared. The **Show CPU temperature** switch is hidden and the lock screen shows only the battery.
- Status bar: the **battery percentage no longer touches the clock** when the clock is on the right.
- `3-KEMBALI-KE-TWRP.bat` still installs TWRP **v2.2**.
- For HyperOS OS3.0.302.0.WNNIDXM.

## ofox-v1.8 — 21 Dec 2026

### ✨ What's new
- **USB OTG:** flash drives formatted without a partition table can now be read (taken from QCerberusQ's OFRP rothko tree).

### 🔧 What's fixed
- **The `.bat` files only use the `fastboot.exe` / `adb.exe` in their own folder.** Run from another folder, a `.bat` could pick up an old fastboot from another program (Minimal ADB, flash tools) and fail with `partition does not exist`. Now it stops before writing and asks you to extract the package into the platform-tools folder.
- Guide: **Install Image** doesn't check the file. An image corrupted while downloading makes the phone loop on the Mi logo, so use the package zip (it checks the sha256) or compare the image's sha256 first.
- `3-KEMBALI-KE-TWRP.bat` still installs TWRP **v2.2**.
- For HyperOS OS3.0.302.0.WNNIDXM.

## ofox-v1.7 — 16 Dec 2026

### ✨ What's new
- **HyperOS version check before writing.** `1-PASANG-ORANGEFOX.bat`, `2-KEMBALIKAN-STOK.bat` and `3-KEMBALI-KE-TWRP.bat` show the package's HyperOS version and only write after you type **Y**. The flashed zip shows the version too.
- `3-KEMBALI-KE-TWRP.bat` installs TWRP **v2.2**, taken straight from the TWRP release: its version and hash are matched against that release.

### 🔧 What's fixed
- `BACA-SAYA.txt`: after installing, choose **Reboot > System**, not Recovery. A recovery with a problem can keep coming back when opened with Reboot > Recovery; enter OrangeFox from a powered-off phone with Power + Volume Up.
- If the phone can't restart by itself after OrangeFox or stock was written, the BAT now says the install worked and how to start the phone.
- **Stricter checks before a release** (audit of 16 Dec 2026), the same as TWRP v2.2.
- For HyperOS OS3.0.302.0.WNNIDXM.

## ofox-v1.6 — 14 Nov 2026

### 🔧 What's fixed
- **OrangeFox no longer crashes while naming a backup.** When the name was cleared with the ✕ button (or replaced by the automatic name) while the cursor was in the middle of the text, the next key crashed OrangeFox and it restarted itself (the screen flickered). After the restart, the Data backup no longer stored the folders' encryption keys, so it might not restore correctly. The cursor now moves back to the end when the text changes.
- Don't restore a Data backup made in ofox-v1.5 after the screen flickered; make a new one.
- For HyperOS OS3.0.302.0.WNNIDXM; `3-KEMBALI-KE-TWRP.bat` installs TWRP **v2.1**.

Tested by the owner on the phone (14 Nov 2026, HyperOS 302): clearing the backup name with ✕ while the cursor was mid-text and typing a new one no longer crashes OrangeFox; a 47 GB Data backup in ofox-v1.6 stores the folders' encryption keys, 25,772× `found fscrypt policy` and 0× `failed to lookup fscrypt` in the backup's `recovery.log` (on par with TWRP). Restoring Data from an OrangeFox backup has not been tested.

## ofox-v1.5 — 13 Nov 2026

### ✨ What's new
- The OrangeFox splash screen shows **Maintained by cogan17** under OrangeFox Recovery, also after the splash is changed in the settings.

### 🔧 What's fixed
- `BUILD-INFO.txt`: the run link is now labelled "Build" (it said "Build TWRP" although it is the OrangeFox run).
- For HyperOS OS3.0.302.0.WNNIDXM; `3-KEMBALI-KE-TWRP.bat` installs TWRP **v2.1**.

### ⚠️ Known issue
- **Do not back up Data in OrangeFox if the screen flickered.** The flicker means OrangeFox crashed and restarted itself. The trigger: the backup name is cleared with the ✕ button (or replaced by the automatic name) while the cursor is in the middle of the text, and you then type. After the restart OrangeFox no longer stores the folders' encryption keys in the Data backup, so that backup may not restore correctly. Use TWRP to back up and restore Data. To be fixed in ofox-v1.6.

Tested by the owner on the phone (14 Nov 2026, HyperOS 302): the TWRP and OrangeFox splash screens show *Maintained by cogan17*; the TWRP top bar has the clock on the left, the centre free and the battery on the right; the version shows under the title; a 31 GB Data backup in OrangeFox succeeded.

## ofox-v1.4 — 9 Nov 2026

### 🔧 What's fixed
- **Android no longer sees `ro.boot.selinux=permissive`.** Since v1.0 the TWRP/OrangeFox `vendor_boot` carried `androidboot.selinux=permissive` on its cmdline, and normal Android boots with that cmdline too. SELinux stayed *Enforcing*, but detector apps (e.g. Duck Detector) flagged it as dangerous. The cmdline is now identical to stock (`bootopt=64S3,32N2,64N2`), and the recovery turns permissive by itself without touching Android.
- The automatic checks now reject an image whose cmdline or bootconfig differs from stock.
- For HyperOS OS3.0.302.0.WNNIDXM; `3-KEMBALI-KE-TWRP.bat` installs TWRP **v2.0**.

Tested by the owner on the phone (9 Nov 2026, HyperOS 302): TWRP v2.0 and ofox-v1.4 boot, decrypt data with the pattern, and `getenforce` in the recovery Terminal shows *Permissive*. In Android, `/proc/bootconfig` no longer contains `selinux`, and Duck Detector (22:30 WIB) shows SELinux *Enforcing* and *System Properties* clean (Boot: Clean), no longer Danger.

## ofox-v1.3 — 7 Nov 2026

### 🔧 What's fixed
- **The phone no longer gets very hot during backup/restore.** Recovery has no chip temperature sensors or thermal throttling like Android, so the CPU ran at full speed up to 3.4 GHz. The mid and big cores are now capped at 2 GHz while in recovery. Tested by the owner on the phone with the same cap (7 Nov 2026, in an air-conditioned room): the phone stays only warm and backups take as long as before. Android is not affected.
- For HyperOS OS3.0.302.0.WNNIDXM; `3-KEMBALI-KE-TWRP.bat` installs TWRP **v1.8** (the latest TWRP release on GitHub).

## ofox-v1.2 — 4 Nov 2026

### ✨ What's new
- **For HyperOS OS3.0.302.0.WNNIDXM** — the same firmware as TWRP v1.8 (kernel `6.1.157` modules, security blobs from the official 302 ROM).
- `3-KEMBALI-KE-TWRP.bat` installs TWRP **v1.8**.
- **ofox-v1.1 stays for OS3.0.301.0.WNNIDXM.**

Tested by the owner on the phone (5 Nov 2026, HyperOS 302): TWRP v1.8 opens and decrypts data with the pattern; ofox-v1.2 was installed from TWRP through Install Image, OrangeFox opens and decrypts data; Android boots normally.

Known issue: the phone gets very hot while in recovery (TWRP and OrangeFox). Don't stay in recovery longer than needed and don't charge there; the cause is being investigated.

## ofox-v1.1 — 3 Nov 2026

### ✨ What's new
- **Yellow warning on a backup's page** (Backups → tap a backup): **Swipe to Restore** restores the backup and replaces Data (photos and Download stay safe). To delete it, tap the **trash icon** at the top right.
- **Yellow warning when deleting a backup:** the swipe deletes only that backup; the data on your phone is not changed.
- The warning follows OrangeFox's language (Indonesian or English).
- The package now includes **PANDUAN-ORANGEFOX.html** (offline manual, Indonesian), and `3-KEMBALI-KE-TWRP.bat` installs TWRP **v1.6**.

Tested by the owner on the phone (3 Nov 2026): both yellow warnings show and are readable, also with a dark theme and a custom font.

## ofox-v1.0 — 30 Oct 2026

The first OrangeFox release for rothko, firmware HyperOS OS3.0.301.0.WNNIDXM (Android 16).

### ✨ What's new
- **OrangeFox R12** (`fox_16.0`) from the same device tree as TWRP: boots, touchscreen, a two-part `vendor_boot` like stock.
- Unlock data with your **pattern** (Gatekeeper). The Weaver chip, which can't be used in recovery, is skipped quickly, so it no longer hangs at "Trying Decryption".
- Indonesian built in, a full file manager, a **KernelSU modules** menu.
- Restoring Data on Android 16 doesn't fail with `extractTarFork() … 255`.
- A full package: the zip can be flashed in TWRP/OrangeFox or used from a PC (`1-PASANG-ORANGEFOX.bat`, `2-KEMBALIKAN-STOK.bat`, `3-KEMBALI-KE-TWRP.bat`).

### 🔒 Hidden for safety
- **Flash current OrangeFox** and auto-reflash after flashing a ROM: they repack `vendor_boot` in a way not yet tested on this phone.

Tested by the owner on the phone (test build, 30 Oct 2026): boot, touchscreen, pattern decryption.
