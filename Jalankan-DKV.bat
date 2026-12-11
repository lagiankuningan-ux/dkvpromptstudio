@echo off
chcp 65001 >nul 2>nul
title DKV Prompt Studio - Local
cd /d "%~dp0"

if not exist "index.html" (
  echo [ERROR] File index.html tidak ditemukan.
  echo Letakkan file .bat ini bersama index.html, lalu jalankan ulang.
  pause
  exit /b 1
)

rem --- Mode 1: server lokal, dipakai kalau Python tersedia ---
where py >nul 2>nul
if not errorlevel 1 goto :server
where python >nul 2>nul
if not errorlevel 1 goto :server

rem --- Mode 2: buka langsung tanpa server ---
echo Python tidak ditemukan - membuka aplikasi langsung dari file.
echo Data (favorit, kuis, badge) tetap tersimpan di browser.
echo Jendela hitam ini boleh ditutup setelah aplikasi terbuka.
start "" "index.html"
timeout /t 6 >nul
exit /b 0

:server
echo Menjalankan server lokal: http://localhost:8080
echo (tutup jendela ini untuk berhenti / Ctrl+C)
start "" cmd /c "timeout /t 2 >nul && start http://localhost:8080"
py -m http.server 8080 --bind 127.0.0.1 2>nul || python -m http.server 8080 --bind 127.0.0.1
exit /b 0
