@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title Ambil Log TWRP - Xiaomi 14T Pro rothko
rem Not next to the script: platform-tools often sits in Program Files, which needs admin rights
set "OUT=%USERPROFILE%\Downloads\LOG-TWRP"
echo.
echo  ==================================================
echo   AMBIL LOG TWRP - Xiaomi 14T Pro / rothko
echo  ==================================================
echo.
echo  Pakai ini kalau TWRP macet atau layarnya tidak muncul.
echo  HP harus tersambung ke komputer dengan kabel USB.
echo.
pause
rem only the adb next to this script, not an old one elsewhere on PATH
if not exist "adb.exe" goto no_adb
set "M="
for /f "skip=1 tokens=1,2" %%a in ('.\adb.exe devices 2^>nul') do if not "%%b"=="" set "M=%%b"
if not defined M goto no_hp
echo  HP terdeteksi, mode: %M%
if not exist "%OUT%" mkdir "%OUT%"
if not exist "%OUT%" goto no_folder
echo  Mengambil log, tunggu sebentar...
call .\adb.exe pull /tmp/recovery.log "%OUT%\recovery.log" >nul 2>&1
call .\adb.exe shell dmesg > "%OUT%\dmesg.txt" 2>&1
call .\adb.exe shell logcat -d > "%OUT%\logcat.txt" 2>&1
call .\adb.exe shell getprop > "%OUT%\getprop.txt" 2>&1
call .\adb.exe shell ps -A > "%OUT%\ps.txt" 2>&1
call .\adb.exe shell find / -xdev > "%OUT%\files.txt" 2>&1
call .\adb.exe shell cat /proc/bus/input/devices > "%OUT%\input.txt" 2>&1
call .\adb.exe shell "ls -la /sys/bus/spi/devices/*/ /proc/fts* /sys/class/touch/*/" > "%OUT%\touch.txt" 2>&1
set "SZ=0"
for %%f in ("%OUT%\dmesg.txt") do set "SZ=%%~zf"
if %SZ% LSS 1000 goto gagal_ambil
echo.
echo  SELESAI. Log tersimpan di:
echo    %OUT%
echo  Folder itu dibuka sekarang. Kirim semua file di dalamnya ke pembuat TWRP.
call explorer "%OUT%"
echo.
echo  Tekan tombol apa saja untuk menyalakan ulang HP ke Android.
pause >nul
call .\adb.exe reboot >nul 2>&1
exit /b 0

:no_adb
echo  [!] adb.exe tidak ada di folder ini.
echo      Salin file ini ke folder platform-tools, lalu jalankan lagi.
goto selesai
:no_folder
echo  [!] Tidak bisa membuat folder %OUT%
goto selesai
:gagal_ambil
echo  [!] Log tidak berhasil diambil. HP tidak dinyalakan ulang.
echo      Cabut lalu pasang lagi kabelnya, kemudian jalankan skrip ini sekali lagi.
goto selesai
:no_hp
echo  [!] HP tidak terdeteksi lewat kabel.
echo      Artinya TWRP belum sempat berjalan. Lakukan ini:
echo       1. Tahan tombol Power 15 detik sampai HP menyala ulang.
echo       2. Biarkan HP masuk ke Android.
echo       3. Buka /sys/fs/pstore dengan Material Files,
echo          lalu kirim semua file di sana ke pembuat TWRP.
:selesai
echo.
pause
exit /b 1
