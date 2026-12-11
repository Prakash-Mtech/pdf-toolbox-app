@echo off
setlocal
cd /d %~dp0
echo == PDF Toolbox APK build helper ==
where npm >nul 2>nul || (echo npm/Node.js not found. Install Node.js first.& exit /b 1)
call npm install || exit /b 1
if not exist android (
  call npx cap add android || exit /b 1
)
call npx cap sync android || exit /b 1
echo.
echo Next: open Android Studio with: npx cap open android
echo Or build debug APK with: cd android ^&^& gradlew.bat assembleDebug
