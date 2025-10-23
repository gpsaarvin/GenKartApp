# GenKart Mobile Installation Script
Write-Host "📱 GenKart Mobile Installation Helper" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan

Write-Host "`n🎯 Choose Installation Method:" -ForegroundColor Yellow
Write-Host "  [1] Build APK for direct installation (Recommended)" -ForegroundColor Green
Write-Host "  [2] Deploy via USB debugging" -ForegroundColor Green  
Write-Host "  [3] Show manual installation guide" -ForegroundColor Green
Write-Host "  [4] Exit" -ForegroundColor Gray

$choice = Read-Host "`nEnter your choice (1-4)"

switch ($choice) {
    "1" {
        Write-Host "`n🏗️ Building APK for your phone..." -ForegroundColor Green
        Write-Host "This will create a file you can directly install on your phone." -ForegroundColor White
        
        # Try to build APK
        Write-Host "`n⚙️ Starting build process..." -ForegroundColor Yellow
        
        try {
            # Set Flutter path
            $env:PATH = "C:\Users\G.P.Saarvin\OneDrive\Desktop\flutter\src\flutter\bin;$env:PATH"
            
            Write-Host "Building release APK..." -ForegroundColor White
            flutter build apk --release
            
            if ($LASTEXITCODE -eq 0) {
                Write-Host "`n✅ APK built successfully!" -ForegroundColor Green
                Write-Host "📁 Location: build\app\outputs\flutter-apk\app-release.apk" -ForegroundColor Cyan
                
                Write-Host "`n📲 Next Steps:" -ForegroundColor Yellow
                Write-Host "1. Copy the APK file to your phone (via USB, email, or cloud)" -ForegroundColor White
                Write-Host "2. On your phone, enable 'Install from unknown sources'" -ForegroundColor White
                Write-Host "3. Tap the APK file on your phone to install" -ForegroundColor White
                Write-Host "4. Launch GenKart and sign in with Google!" -ForegroundColor White
                
                # Try to open the build folder
                if (Test-Path "build\app\outputs\flutter-apk\") {
                    Write-Host "`n🗂️ Opening APK folder..." -ForegroundColor Cyan
                    Start-Process "build\app\outputs\flutter-apk\"
                }
            } else {
                Write-Host "`n❌ APK build failed. Try alternative methods below." -ForegroundColor Red
            }
        } catch {
            Write-Host "`n❌ Error building APK: $_" -ForegroundColor Red
            Write-Host "💡 Try using VS Code instead (F5 key)" -ForegroundColor Yellow
        }
    }
    
    "2" {
        Write-Host "`n📱 USB Debugging Installation" -ForegroundColor Green
        Write-Host "==============================" -ForegroundColor Green
        
        Write-Host "`n📋 Prerequisites:" -ForegroundColor Yellow
        Write-Host "• Phone connected via USB cable" -ForegroundColor White
        Write-Host "• Developer options enabled on phone" -ForegroundColor White
        Write-Host "• USB debugging enabled" -ForegroundColor White
        
        Write-Host "`n🚀 Instructions:" -ForegroundColor Yellow
        Write-Host "1. Open VS Code" -ForegroundColor White
        Write-Host "2. Press F5 (Start Debugging)" -ForegroundColor White
        Write-Host "3. Select 'GenKart - Mobile Debug'" -ForegroundColor White
        Write-Host "4. Choose your device when prompted" -ForegroundColor White
        Write-Host "5. Wait for automatic installation" -ForegroundColor White
    }
    
    "3" {
        Write-Host "`n📖 Opening Installation Guide..." -ForegroundColor Green
        if (Test-Path "INSTALL_MOBILE.md") {
            Start-Process "INSTALL_MOBILE.md"
        } else {
            Write-Host "`n📱 Manual Installation Guide:" -ForegroundColor Yellow
            Write-Host "=============================" -ForegroundColor Yellow
            
            Write-Host "`n🎯 Method 1: Direct APK Installation" -ForegroundColor Green
            Write-Host "1. Run this script and choose option 1 to build APK" -ForegroundColor White
            Write-Host "2. Copy APK to your phone" -ForegroundColor White
            Write-Host "3. Enable 'Unknown sources' in phone settings" -ForegroundColor White
            Write-Host "4. Install APK on phone" -ForegroundColor White
            
            Write-Host "`n🎯 Method 2: VS Code Deployment" -ForegroundColor Green
            Write-Host "1. Connect phone via USB" -ForegroundColor White
            Write-Host "2. Enable USB debugging" -ForegroundColor White
            Write-Host "3. Press F5 in VS Code" -ForegroundColor White
            Write-Host "4. Select your device" -ForegroundColor White
        }
    }
    
    "4" {
        Write-Host "`nGoodbye! Your GenKart app is ready for mobile installation! 📱✨" -ForegroundColor Cyan
        exit
    }
    
    default {
        Write-Host "`n❌ Invalid choice. Please run the script again." -ForegroundColor Red
    }
}

Write-Host "`n🎉 GenKart Features on Mobile:" -ForegroundColor Magenta
Write-Host "• Beautiful splash screen with your custom logo" -ForegroundColor White
Write-Host "• Real Google authentication" -ForegroundColor White
Write-Host "• Working category navigation (T-Shirts, Jerseys, etc.)" -ForegroundColor White
Write-Host "• Product browsing and details" -ForegroundColor White
Write-Host "• User profile with your Google account info" -ForegroundColor White
Write-Host "• Responsive mobile-optimized design" -ForegroundColor White

Read-Host "`nPress Enter to continue"