@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
echo ================================================
echo   Dairy Farm Manager - Android APK Build
echo ================================================
where gradle >nul 2>nul
if errorlevel 1 (
  echo [ERROR] Gradle command was not found.
  echo Open this folder in Android Studio, wait for Gradle Sync,
  echo then choose Build ^> Build Bundle(s) / APK(s) ^> Build APK(s).
  echo Expected output: app\build\outputs\apk\debug\app-debug.apk
  pause
  exit /b 1
)
gradle --version
if errorlevel 1 goto failed
gradle --no-daemon assembleDebug
if errorlevel 1 goto failed
echo.
echo BUILD SUCCESSFUL
 echo APK: %CD%\app\build\outputs\apk\debug\app-debug.apk
pause
exit /b 0
:failed
echo.
echo BUILD FAILED. Review the Gradle error above.
pause
exit /b 1
