@echo off
echo 📱 GenKart Mobile Installer
echo ===========================

echo 🔍 Method 1: Building APK for direct installation
echo ================================================

echo 1. First, let's try to build the APK...
flutter build apk --release

if %errorlevel% equ 0 (
    echo ✅ APK built successfully!
    echo 📁 APK Location: build\app\outputs\flutter-apk\app-release.apk
    echo.
    echo 📲 To install on your phone:
    echo 1. Copy the APK file to your phone
    echo 2. Enable "Install from unknown sources" in phone settings
    echo 3. Tap the APK file on your phone to install
    echo 4. Launch GenKart app!
    pause
) else (
    echo ❌ APK build failed. Trying alternative methods...
    echo.
    echo 🔍 Method 2: Using VS Code Debug
    echo ================================
    echo 1. Connect your phone via USB
    echo 2. Enable USB Debugging in Developer Options
    echo 3. Open VS Code
    echo 4. Press F5 and select your device
    echo.
    echo 🔍 Method 3: Using Android Studio
    echo =================================
    echo 1. Open this project in Android Studio
    echo 2. Connect your phone
    echo 3. Click Run button
    echo.
    pause
)