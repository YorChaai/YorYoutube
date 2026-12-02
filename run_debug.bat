@echo off
title YorYoutube - Flutter Debug Runner (Laptop)
setlocal

echo ========================================================
echo   YorYoutube Debug Mode (Backend + Flutter Debug Log)
echo ========================================================

where.exe adb >nul 2>&1
if not errorlevel 1 adb -d reverse tcp:8000 tcp:8000 >nul 2>&1

REM Jalankan backend Python di jendela terpisah jika port 8000 belum aktif
powershell -NoProfile -Command "try { $r = Invoke-WebRequest -Uri 'http://127.0.0.1:8000/api/settings' -UseBasicParsing -TimeoutSec 1; exit 0 } catch { exit 1 }"
if errorlevel 1 (
    echo [1/2] Menyalakan Backend FastAPI di port 8000...
    start "YorYoutube Backend (8000)" cmd /k "cd /d %~dp0backend && python -m uvicorn main:app --host 0.0.0.0 --port 8000"
    timeout /t 2 /nobreak >nul
) else (
    echo [1/2] Backend port 8000 sudah aktif.
)

set TARGET_DEVICE=%1
if "%TARGET_DEVICE%"=="" set TARGET_DEVICE=windows

echo [2/2] Menjalankan flutter run -d %TARGET_DEVICE% (Debug Console)...
echo       Tekan 'r' untuk Hot Reload, 'R' untuk Hot Restart, 'q' untuk keluar.
echo.
cd /d %~dp0frontend
flutter run -d %TARGET_DEVICE%

echo.
echo Proses flutter run selesai.
pause
