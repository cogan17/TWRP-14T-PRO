# ❓ FAQ

[← Back to README](../README.en.md) · <img src="https://flagcdn.com/24x18/id.png" width="22" alt=""> [Bahasa Indonesia](tanya-jawab.md)

Common questions, from real experience on this phone.

---

### Download and install

**Which file do I download?** From **[Releases](https://github.com/cogan17/TWRP-14T-PRO/releases)** or **[Telegram](https://t.me/coganTWRP)**, the version that **matches your HyperOS**. None there? If TWRP/OrangeFox is already installed, the latest package zip works on every stock HyperOS (DWYOR, at your own risk). Not from the *Actions* tab — the *artifacts* there are for testing, not for installing.

**Why are the `.bat` files and the `.img` for only one HyperOS version?** The TWRP/OrangeFox images here are **not generic images** like a GKI `boot.img`. Besides recovery, `vendor_boot` holds Android's boot modules and files, copied **exactly** from that stock ROM version. On another ROM or version recovery may still open, but Android can **bootloop**. Every release title names its firmware. The **package zip** (since v2.3 and ofox-v1.10) isn't tied to a version, because it takes that Android part from the phone itself; in FASTBOOT a PC can't read it, so the `.bat` files stay per version. Already installed it on another ROM? Restore `vendor_boot` from your own ROM's backup; the `STOK-…` file in the package only fits the firmware in its name. Custom ROMs (e.g. based on the Vietnamese ROM) are not supported.

**`TWRP-…` vs `STOK-…`?** `TWRP-…` installs TWRP. `STOK-…` (*stock*) **removes** TWRP and goes back to Xiaomi's original. Both go to `vendor_boot`, so don't mix them up.

**The package zip is refused: *Invalid zip file format*.** Zips from v1.3 and older are for a PC only. Since **v1.4** the package zip can be flashed straight in TWRP. Use the latest version, or **Install Image** with the `TWRP-…` file.

**How do I know the file is genuine?** See [Authenticity & Credits](keaslian-dan-kredit.en.md).

### Entering and using TWRP

**How do I enter TWRP?** From a powered-off phone, hold **Power + Volume Up**. Details: [Enter TWRP](masuk-twrp.en.md).

**The phone keeps going into recovery and won't leave.** That's a *boot-recovery* loop. Hold **Power + Volume Down** until FASTBOOT, then run `1-PASANG-TWRP.bat` or `2-KEMBALIKAN-STOK.bat` from a PC.

**My pattern is refused / data won't unlock.** See [Encryption & Pattern](enkripsi-dan-pola.en.md). Don't retry the pattern over and over.

**Second Space (user 999) won't unlock.** If you ever factory reset from TWRP, Second Space's keys were erased with it and its data can't be recovered.

**The battery always shows 100%.** Fixed since **v1.2**.

**Which menus are dangerous?** See the [TWRP Menu Tour](menu-twrp.en.md).

**Is ADB in recovery safe?** While TWRP/OrangeFox is open, ADB runs with root access **without asking for approval**, like every TWRP and OrangeFox. This is on purpose: `3-AMBIL-LOG.bat`, `4-LOG-BOOTLOOP.bat` and sideload need it, and recovery has no approval screen. So while in recovery, especially after unlocking data with your pattern, **don't plug the phone into a PC or public charger you don't trust**, and don't leave it in recovery unattended. In normal Android, ADB still asks for approval as usual.

### Backup, restore, reset

**Restoring Data fails with `extractTarFork() … 255`.** A bug in v1.4 and older, fixed in **v1.5**. Emergency steps: [Backup → Restoring Data](backup.en.md#restoring-data).

**After a factory reset from TWRP, APKs won't install.** That's **FRP**. The Play Store and MT Manager still work; flashing the full stock ROM clears it. Explained in [Reset & FRP](reset-dan-frp.en.md).

**Can I restore a Data backup onto a different HyperOS version?** No. See [Update HyperOS](update-hos.en.md).

**File system repair fails with *device or resource busy*.** Turn MTP off first: **Mount → Disable MTP**.

### Updates and more

**TWRP is gone after a HyperOS update.** Expected — the update overwrites `vendor_boot`. Install the matching TWRP again. See [Update HyperOS](update-hos.en.md).

**How do I update TWRP?** Flash the newest package zip in TWRP, or run `5-UPDATE-LEWAT-TWRP.bat` from a PC. See [Install / Update](pasang.en.md).

**Root modules act up after a restore.** Reinstall the module. See [Root & Kernel](root-dan-kernel.en.md).

**TWRP or OrangeFox?** Both are made for this phone and can replace each other. See the [OrangeFox guide](orangefox/README.en.md).
