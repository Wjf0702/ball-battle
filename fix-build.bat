@echo off
title Ball Battle Build Fix
echo ========================================
echo   Ball Battle Android Build Fix
echo ========================================
echo.

echo [1/4] Closing Android Studio...
taskkill /F /IM studio64.exe /IM androidstudio.exe 2>nul
timeout /t 2 /nobreak >nul

echo [2/4] Stopping Gradle daemon...
cd /d D:\ball-battle-android
call gradlew.bat --stop 2>nul
timeout /t 2 /nobreak >nul

echo [3/4] Cleaning project cache...
rmdir /S /Q "D:\ball-battle-android\.gradle" 2>nul
rmdir /S /Q "D:\ball-battle-android\app\build" 2>nul
rmdir /S /Q "D:\ball-battle-android\app\.gradle" 2>nul
rmdir /S /Q "D:\ball-battle-android\app\.idea" 2>nul

echo [4/4] Cleaning Gradle global cache...
rmdir /S /Q "C:\Users\%USERNAME%\.gradle\caches\8.13\transforms\b68e8b270320703b52df3b5bb78eea31" 2>nul
rmdir /S /Q "C:\Users\%USERNAME%\.gradle\caches\8.13\transforms\d680e08bc3ccf96d317dced3d6ba961c" 2>nul

echo.
echo ========================================
echo   Cleanup finished!
echo ========================================
echo Reopen Android Studio and open:
echo D:\ball-battle-android
echo Then Build -^> Build APK(s)
echo.
pause
