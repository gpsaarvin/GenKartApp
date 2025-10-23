# 🚀 GenKart App - Complete Setup & Run Guide

## 📋 Quick Start Methods

### Method 1: VS Code Debug Panel (Easiest)
1. **Open Debug Panel**: Press `Ctrl + Shift + D`
2. **Select Configuration**:
   - **"GenKart - Chrome Desktop"** → For web browser
   - **"GenKart - Mobile Debug"** → For connected phone
3. **Click ▶️ Start Debugging**

### Method 2: VS Code Command Palette
1. Press `Ctrl + Shift + P`
2. Type: `Flutter: Select Device`
3. Choose your target device (Chrome/Mobile)
4. Press `F5` to run

### Method 3: VS Code Tasks
1. Press `Ctrl + Shift + P`
2. Type: `Tasks: Run Task`
3. Choose:
   - **"Flutter: Run on Chrome"** → Desktop
   - **"Flutter: Run on Mobile"** → Phone

---

## 🔧 Setup Requirements

### For Desktop (Chrome):
✅ No additional setup needed - just run!

### For Mobile (Android):
1. **Enable Developer Options**:
   - Settings → About Phone → Tap "Build Number" 7 times
   - Settings → Developer Options → Enable "USB Debugging"

2. **Connect via USB**:
   - Use USB cable to connect phone to PC
   - Allow USB debugging when prompted

3. **Check Device Connection**:
   - Run: `adb devices` in terminal
   - Your device should appear in the list

### For Mobile (iOS):
1. **Requirements**:
   - macOS with Xcode installed
   - Apple Developer Account
   - iPhone connected via USB

---

## 🛠️ Troubleshooting

### Problem: "Flutter command not found"
**Solution 1**: Use VS Code Flutter extension (no terminal needed)
**Solution 2**: Fix Flutter PATH:
```powershell
# Find Flutter installation
Get-ChildItem C:\ -Recurse -Name "flutter.exe" -ErrorAction SilentlyContinue

# Add to PATH (replace with your actual path)
$env:PATH = "C:\flutter\bin;$env:PATH"
```

### Problem: "No devices found"
**For Android**:
```powershell
# Install ADB drivers
# Restart ADB service
adb kill-server
adb start-server
adb devices
```

### Problem: App doesn't load properly
1. **Clean and rebuild**:
   - `flutter clean`
   - `flutter pub get`
   - `flutter run`

---

## 🎯 Expected Features

### ✅ Working Features:
- **Splash Screen** with custom gradient logo
- **Onboarding** with smooth animations
- **Google Authentication** (simplified login)
- **Home Screen** with product categories
- **Category Navigation** → Now fully functional!
- **Product Details** with customization options
- **Responsive Design** for mobile & desktop

### 🔥 Category Navigation:
- **T-Shirts** → Cotton tees, hoodies, polos
- **Jerseys** → Sports jerseys
- **Mobile Cases** → Phone protection cases  
- **Shoes** → Custom sneakers
- **Watches** → Smart watches

---

## 🚀 Launch Commands

### Desktop (Chrome):
```bash
flutter run -d chrome
```

### Mobile:
```bash
flutter run
```

### Build APK:
```bash
flutter build apk
```

---

## 📱 Device Selection

The app will automatically detect:
- **Chrome** → For desktop testing
- **Connected Android** → Via USB debugging
- **Connected iOS** → Via USB (Mac only)
- **Emulators** → Android Studio/Xcode simulators

---

## 🎨 App Theme

Your GenKart app features:
- **Custom Logo**: Circular gradient (cyan→purple→pink→orange)
- **Material Design 3**: Modern, clean interface
- **Responsive Layout**: Works on phones, tablets, desktop
- **Color Theming**: Category-specific color schemes

---

## 💡 Pro Tips

1. **Use VS Code Debug Panel** for easiest setup
2. **Keep phone connected** via USB for mobile testing
3. **Hot reload** works - make changes and see them instantly!
4. **Check VS Code bottom bar** for device selection
5. **Use Chrome DevTools** for web debugging

---

Ready to launch your GenKart e-commerce app! 🛒✨