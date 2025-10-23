# 🏗️ GenKart APK Build & Installation Guide

## 📦 Building APK File

Since the Flutter command line isn't working directly, here are several methods to build your GenKart APK:

---

### Method 1: VS Code Command Palette (Recommended)

1. **Open Command Palette** → Press `Ctrl + Shift + P`
2. **Type:** `Tasks: Run Task`
3. **Select:** `Flutter: Build APK`
4. **Wait for completion** (5-10 minutes)
5. **APK Location:** `build\app\outputs\flutter-apk\app-release.apk`

### Method 2: VS Code Terminal

1. **Open Terminal** → Press `Ctrl + ~`
2. **Run command:**
   ```
   flutter build apk --release
   ```
3. **Wait for build completion**

### Method 3: Android Studio

1. **Open project** in Android Studio
2. **Build menu** → Build Bundle(s) / APK(s) → Build APK(s)
3. **Wait for build** to complete
4. **APK created** in same location

---

## 📲 Installing APK on Your Android Phone

### Step 1: Transfer APK to Phone

**Option A: USB Cable**
- Connect phone to PC
- Copy `app-release.apk` to Downloads folder
- Safely eject phone

**Option B: Cloud Storage**
- Upload APK to Google Drive/OneDrive
- Download on phone from cloud app

**Option C: Email**
- Email APK to yourself
- Download attachment on phone

### Step 2: Enable Unknown Sources

1. **Settings** → **Security & Privacy**
2. **Install unknown apps** → Select your file manager
3. **Toggle ON** "Allow from this source"

*Alternative path: Settings → Apps → Special access → Install unknown apps*

### Step 3: Install APK

1. **Open file manager** on phone
2. **Navigate** to Downloads folder
3. **Tap** `app-release.apk` file
4. **Tap Install** button
5. **Wait** for installation completion
6. **Tap Open** or find GenKart in app drawer

---

## 🎯 APK File Details

- **File Name:** `app-release.apk`
- **Location:** `build\app\outputs\flutter-apk\app-release.apk`
- **Size:** ~50-100 MB (estimated)
- **Target:** Android 5.0+ (API level 21+)

---

## 📱 What Happens After Installation

### 1. App Launch
- GenKart icon appears in app drawer
- Tap icon to launch

### 2. First Run Experience
- **Splash Screen** (2 seconds)
  - Custom gradient logo
  - "GenKart" branding
  - "Style. Customize. Own it." tagline

### 3. Authentication
- **Google Sign-In** button
- Uses Firebase authentication
- Your Google account integration

### 4. Home Screen
- **Personalized greeting** ("Hi, [Your Name]!")
- **Profile picture** from Google account
- **Category navigation** buttons
- **Product carousel**

### 5. App Features
- **T-Shirts Category** → Cotton tees, hoodies, polos
- **Jerseys Category** → Sports jerseys
- **Mobile Cases** → Phone protection cases
- **Shoes Category** → Custom sneakers
- **Watches Category** → Smart watches
- **Product Details** → View and customize items
- **User Profile** → Sign out, account management

---

## 🔧 Troubleshooting APK Installation

### APK Won't Install
- **Check storage space** (need 500MB+ free)
- **Enable unknown sources** for file manager
- **Disable Play Protect** temporarily
- **Restart phone** and try again

### App Crashes on Launch
- **Android version** must be 5.0+
- **Clear app cache** if available
- **Restart phone** after installation
- **Free up more storage** space

### Google Sign-In Issues
- **Check internet connection**
- **Use valid Google account**
- **Allow app permissions** when prompted

---

## ⚡ Quick APK Build Checklist

- [ ] **VS Code open** with GenKartApp project
- [ ] **Command Palette** → `Ctrl + Shift + P`
- [ ] **Run Task** → "Flutter: Build APK"
- [ ] **Wait for completion** (5-10 minutes)
- [ ] **Check APK location** → `build\app\outputs\flutter-apk\`
- [ ] **Transfer to phone** via preferred method
- [ ] **Enable unknown sources** on phone
- [ ] **Install APK** by tapping file
- [ ] **Launch GenKart** from app drawer

---

## 🎉 Success Indicators

✅ **APK builds successfully** → No error messages in VS Code  
✅ **File exists** → APK file present in build folder  
✅ **Transfer completes** → APK copied to phone  
✅ **Installation succeeds** → "App installed" message  
✅ **App launches** → GenKart splash screen appears  
✅ **Authentication works** → Google sign-in successful  
✅ **Navigation functions** → Categories and products work  

---

## 📞 Alternative Solutions

If APK build fails:
1. **Try VS Code F5 method** → Direct USB deployment
2. **Use Android Studio** → Full IDE build environment
3. **Check Flutter installation** → Verify Flutter setup
4. **Update dependencies** → `flutter pub get` command

---

**Your GenKart e-commerce app is ready for APK installation! 📱🛒✨**