# 🦊 OrangeFox for Xiaomi 14T Pro

[← Back to README](../../README.en.md) · <img src="https://flagcdn.com/24x18/id.png" width="22" alt=""> [Bahasa Indonesia](README.md)

OrangeFox is a TWRP-based recovery with a new look and extra features. Here it is built from **the same device tree** as TWRP, so its hardware support, modules and decryption are the same proven ones.

> ⚠️ **Stock HyperOS only.** The package zip (since ofox-v1.10) works on every version, but is only tested on `OS3.0.302.0.WNNIDXM`; other versions are **DWYOR** (at your own risk). The `.bat` files and the `.img` are only for the version in the release title. With the wrong version or a custom ROM, Android can bootloop. Explained in the [README](../../README.en.md).

> TWRP and OrangeFox **live in the same place** (`vendor_boot`). Only one is installed at a time, and each can replace the other whenever you like.

---

## Status

| | |
|---|---|
| Base | OrangeFox R12 (`fox_16.0`, Android 16) |
| Firmware | HyperOS OS3.0.302.0.WNNIDXM; package zip: every stock HyperOS (DWYOR) |
| Boot, touchscreen | ✅ tested by the owner on the phone |
| Data decryption with the **pattern** | ✅ tested by the owner on the phone |
| Indonesian language | ✅ built in |
| Second Space (user 999) | ⚠️ same as TWRP |

## TWRP or OrangeFox?

| | TWRP | OrangeFox |
|---|---|---|
| Look | classic | modern, themeable |
| File manager | basic | full (multi-select, zip/unzip, editor) |
| KernelSU modules from recovery | ❌ (manually via File Manager) | ✅ **KernelSU modules** menu |
| Size | smaller | larger, still fits |
| Track record on this phone | tested the longest | new (v1.0) |

Not sure? Use **TWRP**. Want more features? Try **OrangeFox** — going back to TWRP takes one step.

## Guides

| | |
|---|---|
| 📘 **[Complete Manual](buku-manual.en.md)** | Everything in one book: download, install, every menu, backup, root, settings, issues |
| 📥 **[Install & Go Back](pasang.en.md)** | Install OrangeFox, update it, go back to TWRP or stock |
| 🧭 **[OrangeFox Menu Tour](menu.en.md)** | What each menu does, which are dangerous |
| 🩺 **[Issues & Logs](masalah-dan-log.en.md)** | When something goes wrong |
| 📝 **[Release Notes](../../CHANGELOG-orangefox.en.md)** | What is new and fixed in each `ofox-…` version |

TWRP guides that also apply to OrangeFox: [Enter recovery](../masuk-twrp.en.md) · [Encryption & Pattern](../enkripsi-dan-pola.en.md) · [Backup](../backup.en.md) · [Update HyperOS](../update-hos.en.md) · [Root & Kernel](../root-dan-kernel.en.md) · [Reset & FRP](../reset-dan-frp.en.md)

## Credits

[OrangeFox Recovery Project](https://gitlab.com/OrangeFox) · TeamWin Recovery Project · original tree [JonesqPacMan](https://github.com/JonesqPacMan/android_device_xiaomi_rothko_twrp) · maintainer **Cogan17**. See [Authenticity & Credits](../keaslian-dan-kredit.en.md).
