Write-Host "📱 GenKart Mobile Installer" -ForegroundColor Cyan
Write-Host "=========================" -ForegroundColor Cyan

Write-Host ""
Write-Host "🎯 Installation Methods:" -ForegroundColor Yellow
Write-Host "  1. Build APK for direct installation"
Write-Host "  2. Use VS Code for direct deployment" 
Write-Host "  3. View installation guide"

Write-Host ""
$choice = Read-Host "Choose method (1-3)"

if ($choice -eq "1") {
    Write-Host ""
    Write-Host "🏗️ Building APK..." -ForegroundColor Green
    
    # Build APK using VS Code task instead of command line
    Write-Host "Use VS Code Command Palette (Ctrl+Shift+P):"
    Write-Host "1. Type 'Tasks: Run Task'"
    Write-Host "2. Select 'Flutter: Build APK'"
    Write-Host "3. Wait for build completion"
    Write-Host "4. APK will be in: build\app\outputs\flutter-apk\"
    
} elseif ($choice -eq "2") {
    Write-Host ""
    Write-Host "📱 VS Code Direct Deploy:" -ForegroundColor Green
    Write-Host "1. Connect phone via USB"
    Write-Host "2. Enable USB Debugging on phone"
    Write-Host "3. Press F5 in VS Code"
    Write-Host "4. Select your device"
    
} else {
    Write-Host ""
    Write-Host "📖 Installation Guide:" -ForegroundColor Green
    Write-Host "Check INSTALL_MOBILE.md for complete instructions"
}

Write-Host ""
Write-Host "🎉 Your GenKart app includes:" -ForegroundColor Magenta
Write-Host "✅ Google Authentication with Firebase"
Write-Host "✅ Beautiful custom logo and branding" 
Write-Host "✅ Working category navigation"
Write-Host "✅ Product browsing and details"
Write-Host "✅ Mobile-optimized touch interface"
Write-Host "✅ User profile integration"

Write-Host ""
Read-Host "Press Enter to continue"