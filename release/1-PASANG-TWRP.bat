@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title Pasang TWRP - Xiaomi 14T Pro rothko
set "IMG=@TWRP_IMG@"
set "SHA=@TWRP_SHA256@"
echo.
echo  ==================================================
echo   PASANG TWRP - Xiaomi 14T Pro / rothko
echo   Untuk firmware @VERSION@
echo   @KET@
echo  ==================================================
echo.
echo  Data di HP TIDAK dihapus. Kalau ada masalah atau HP bootloop,
echo  jalankan 2-KEMBALIKAN-STOK.bat untuk mengembalikan seperti semula.
echo.
call :cek_versi
if errorlevel 1 goto gagal
call :siapkan
if errorlevel 1 goto gagal
echo  Langkah:
echo   1. Matikan HP.
echo   2. Tahan tombol Power + Volume Bawah sampai muncul tulisan FASTBOOT.
echo   3. Sambungkan HP ke komputer dengan kabel USB.
echo.
pause
call :cek_hp
if errorlevel 1 goto gagal
echo.
echo  Memasang TWRP, jangan cabut kabel...
call .\fastboot.exe flash vendor_boot "%IMG%"
if errorlevel 1 goto gagal_flash
echo.
echo  BERHASIL. HP sekarang menyala ke Android dulu, tunggu sampai selesai.
echo.
echo  Cara masuk TWRP:
echo   1. Matikan HP.
echo   2. Tahan tombol Power + Volume Atas sampai logo Mi muncul, lalu lepas.
echo.
echo  PENTING untuk percobaan pertama:
echo   - Kalau TWRP minta PIN atau pola, tekan CANCEL dulu.
echo   - Coba sentuh layar. Kalau berfungsi, pilih Reboot lalu System.
echo   - Kalau TWRP tidak terbuka, HP akan menyala ulang. Itu aman,
echo     data tidak hilang. Biarkan HP masuk ke Android.
rem Normal boot, not "reboot recovery": that writes boot-recovery to misc, so a TWRP that crashes would bootloop
call .\fastboot.exe reboot >nul 2>&1
if errorlevel 1 goto reboot_gagal
echo.
pause
exit /b 0

:cek_versi
rem the phone cannot tell its HyperOS version in FASTBOOT or recovery, so the owner confirms it
echo  Paket ini HANYA untuk HyperOS @VERSION@ (ROM stok).
echo  Cek di HP: Setelan - Tentang ponsel. Versi lain atau custom ROM bisa bootloop.
set "OK="
set /p "OK= Versi HyperOS di HP sama persis? Ketik Y lalu Enter: "
echo.
if /i "%OK%"=="Y" exit /b 0
exit /b 1

:reboot_gagal
echo.
echo  [i] TWRP sudah terpasang, tapi HP tidak bisa dinyalakan ulang otomatis.
echo      Tidak perlu memasang ulang. Di layar FASTBOOT tahan tombol Power
echo      sampai HP menyala ulang.
echo.
pause
exit /b 0

:siapkan
rem only the fastboot next to this script: an old one elsewhere on PATH (Minimal ADB, flash tools)
rem may not know vendor_boot has slots and fails with "partition does not exist" (16 Dec 2026)
if not exist "fastboot.exe" goto no_fastboot
if not exist "%IMG%" goto no_file
echo  Memeriksa file TWRP...
set "H="
for /f "skip=1 delims=" %%a in ('certutil -hashfile "%IMG%" SHA256') do if not defined H set "H=%%a"
set "H=%H: =%"
if /i not "%H%"=="%SHA%" goto bad_file
echo  File TWRP OK.
echo.
exit /b 0
:no_fastboot
echo  [!] fastboot.exe tidak ada di folder ini.
echo      Salin SEMUA file paket ini ke folder platform-tools (yang berisi fastboot.exe),
echo      lalu jalankan lagi dari folder itu.
exit /b 1
:no_file
echo  [!] File %IMG% tidak ada di folder ini.
echo      Ekstrak ulang semua file dari zip paket ke folder yang sama.
exit /b 1
:bad_file
echo  [!] File %IMG% rusak atau bukan file yang benar.
echo      Unduh ulang paketnya.
exit /b 1

:cek_hp
set "DEV="
for /f %%a in ('.\fastboot.exe devices 2^>nul') do set "DEV=%%a"
if not defined DEV goto no_hp
set "P="
for /f "tokens=1,2" %%a in ('.\fastboot.exe getvar product 2^>^&1') do if /i "%%a"=="product:" set "P=%%b"
if not defined P goto wrong_hp
if /i not "%P%"=="rothko" goto wrong_hp
echo  HP terdeteksi: %P%
exit /b 0
:no_hp
echo  [!] HP belum terdeteksi dalam mode FASTBOOT.
echo      Pastikan layar HP bertuliskan FASTBOOT dan kabel tersambung, lalu jalankan lagi.
exit /b 1
:wrong_hp
echo  [!] Perangkat yang tersambung bukan Xiaomi 14T Pro - rothko. Terdeteksi: %P%
exit /b 1

:gagal
echo.
echo  Proses dihentikan. HP kamu TIDAK diubah.
echo.
pause
exit /b 1

:gagal_flash
echo.
echo  [!] Gagal memasang TWRP. Jalankan 2-KEMBALIKAN-STOK.bat sekarang,
echo      lalu kirim pesan kesalahan di atas ke pembuat TWRP.
echo.
pause
exit /b 1
