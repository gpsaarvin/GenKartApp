@echo off
echo 🏗️ GenKart APK Builder
echo ===================

echo.
echo 📋 Attempting to build APK using different methods...

REM Method 1: Try flutter from PATH
echo Method 1: Using flutter command...
flutter build apk --release
if %errorlevel% equ 0 (
    echo ✅ APK built successfully using flutter command!
    goto success
)

REM Method 2: Try with full path
echo Method 2: Using full Flutter path...
"C:\flutter\bin\flutter.bat" build apk --release
if %errorlevel% equ 0 (
    echo ✅ APK built successfully using full path!
    goto success
)

REM Method 3: Alternative path
echo Method 3: Trying alternative path...
"C:\Users\%USERNAME%\OneDrive\Desktop\flutter\bin\flutter.bat" build apk --release
if %errorlevel% equ 0 (
    echo ✅ APK built successfully using alternative path!
    goto success
)

REM If all fail, show instructions
echo.
echo ❌ Automatic APK build failed. Manual steps required:
echo.
echo 📋 Manual Build Instructions:
echo 1. Open VS Code with this project
echo 2. Press Ctrl+Shift+P (Command Palette)
echo 3. Type: Tasks: Run Task
echo 4. Select: Flutter: Build APK
echo 5. Wait 5-10 minutes for completion
echo.
echo Alternative:
echo 1. Press Ctrl+~ (Open Terminal)
echo 2. Type: flutter build apk --release
echo 3. Wait for completion
echo.
goto end

:success
echo.
echo 🎉 APK Build Completed Successfully!
echo =====================================
echo.
echo 📁 APK Location: build\app\outputs\flutter-apk\app-release.apk
echo 📏 Estimated Size: ~50-100 MB
echo.
echo 📲 Installation Instructions:
echo 1. Copy APK file to your Android phone
echo 2. Enable "Install from unknown sources" in phone settings
echo 3. Tap the APK file on your phone to install
echo 4. Launch GenKart from your app drawer!
echo.
echo Opening APK folder...
if exist "build\app\outputs\flutter-apk\" (
    start "" "build\app\outputs\flutter-apk\"
    echo ✅ APK folder opened in File Explorer
) else (
    echo ❌ APK folder not found. Build may have failed.
)

:end
echo.
pause