@echo off
color 0B
echo.
echo 📱 GenKart Mobile Installation Guide
echo ===================================
echo.
echo 🎯 Installation Methods:
echo.
echo [1] Build APK File (Recommended)
echo     - Creates app-release.apk file
echo     - Install directly on any Android phone
echo     - No USB connection needed
echo.
echo [2] USB Direct Install
echo     - Connect phone via USB cable
echo     - Automatic installation via VS Code
echo     - Requires USB debugging enabled
echo.
echo [3] View Complete Guide
echo     - Open detailed installation instructions
echo     - Multiple methods explained
echo     - Troubleshooting tips included
echo.

set /p choice="Choose method (1, 2, or 3): "

if "%choice%"=="1" goto build_apk
if "%choice%"=="2" goto usb_install  
if "%choice%"=="3" goto show_guide
goto invalid

:build_apk
echo.
echo 🏗️ Building APK for Android Installation
echo =======================================
echo.
echo 📋 Steps to build APK:
echo 1. Open VS Code Command Palette (Ctrl+Shift+P)
echo 2. Type: Tasks: Run Task
echo 3. Select: Flutter: Build APK
echo 4. Wait 5-10 minutes for build completion
echo 5. APK will be created at: build\app\outputs\flutter-apk\app-release.apk
echo.
echo 📲 Steps to install APK on your phone:
echo 1. Copy APK file to your phone (USB, email, cloud storage)
echo 2. On phone: Settings → Security → Install unknown apps → Enable
echo 3. Open file manager on phone → Navigate to APK file
echo 4. Tap app-release.apk → Tap Install
echo 5. Launch GenKart from app drawer!
echo.
goto success

:usb_install
echo.
echo 📱 USB Direct Installation
echo ========================
echo.
echo 📋 Prerequisites:
echo • Android phone connected via USB cable
echo • Developer options enabled on phone
echo • USB debugging enabled in developer options
echo • Allow computer access when prompted on phone
echo.
echo 📋 Installation steps:
echo 1. Open VS Code with GenKartApp project
echo 2. Press F5 (Start Debugging)
echo 3. Select "GenKart - Mobile Debug" 
echo 4. Choose your phone from device list
echo 5. Wait for automatic build and installation
echo 6. App will launch on your phone!
echo.
goto success

:show_guide
echo.
echo 📖 Opening Complete Installation Guide...
if exist "INSTALL_MOBILE.md" (
    start "" "INSTALL_MOBILE.md"
    echo Guide opened in your default markdown viewer.
) else (
    echo Guide file not found. Here's a quick summary:
    echo.
    echo Method 1: APK Installation
    echo - Build APK using VS Code tasks
    echo - Transfer to phone and install manually
    echo.
    echo Method 2: USB Debugging
    echo - Connect phone via USB
    echo - Use VS Code F5 for direct installation
    echo.
    echo Method 3: Android Studio
    echo - Open project in Android Studio
    echo - Use Run button for deployment
)
echo.
goto success

:invalid
echo.
echo ❌ Invalid choice. Please run the script again and choose 1, 2, or 3.
echo.
goto end

:success
echo.
echo 🎉 GenKart App Features:
echo =====================
echo ✅ Beautiful splash screen with gradient logo
echo ✅ Real Google Firebase authentication  
echo ✅ Working category navigation (T-Shirts, Jerseys, Cases, Shoes, Watches)
echo ✅ Product browsing with real images from Unsplash
echo ✅ User profile showing Google account info
echo ✅ Mobile-optimized touch interface
echo ✅ Smooth animations and transitions
echo.
echo 📱 Your custom e-commerce app is ready for mobile installation!
echo.

:end
pause