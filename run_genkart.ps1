# Flutter Setup Script for GenKart App
Write-Host "🚀 Setting up Flutter environment for GenKart..." -ForegroundColor Cyan

# Common Flutter installation paths
$flutterPaths = @(
    "C:\flutter\bin",
    "C:\src\flutter\bin", 
    "C:\tools\flutter\bin",
    "$env:USERPROFILE\flutter\bin",
    "$env:USERPROFILE\OneDrive\Desktop\flutter\bin",
    "$env:USERPROFILE\AppData\Local\flutter\bin",
    "$env:USERPROFILE\fvm\default\bin"
)

$flutterFound = $false

foreach ($path in $flutterPaths) {
    if (Test-Path "$path\flutter.bat") {
        Write-Host "✅ Found Flutter at: $path" -ForegroundColor Green
        $env:PATH = "$path;$env:PATH"
        $flutterFound = $true
        break
    }
}

if (-not $flutterFound) {
    Write-Host "❌ Flutter not found in common locations." -ForegroundColor Red
    Write-Host "Please install Flutter or update the path in this script." -ForegroundColor Yellow
    Read-Host "Press Enter to continue..."
    exit 1
}

Write-Host "📱 Checking available devices..." -ForegroundColor Cyan
flutter devices

Write-Host "`n🎯 Available commands:" -ForegroundColor Yellow
Write-Host "  flutter run -d chrome    # Run on Chrome browser" -ForegroundColor White
Write-Host "  flutter run              # Run on connected mobile device" -ForegroundColor White
Write-Host "  flutter build apk        # Build APK for Android" -ForegroundColor White
Write-Host "  flutter devices          # List all devices" -ForegroundColor White

Write-Host "`n🚀 Ready to run GenKart! Choose your platform:" -ForegroundColor Green
Write-Host "  [1] Run on Chrome (Desktop)" -ForegroundColor Cyan
Write-Host "  [2] Run on Mobile Device" -ForegroundColor Cyan
Write-Host "  [3] Build APK for Android" -ForegroundColor Cyan
Write-Host "  [4] Just open PowerShell with Flutter" -ForegroundColor Cyan

$choice = Read-Host "`nEnter your choice (1-4)"

switch ($choice) {
    "1" {
        Write-Host "🌐 Starting GenKart on Chrome..." -ForegroundColor Green
        flutter run -d chrome
    }
    "2" {
        Write-Host "📱 Starting GenKart on mobile device..." -ForegroundColor Green
        flutter run
    }
    "3" {
        Write-Host "📦 Building APK for Android..." -ForegroundColor Green
        flutter build apk
        Write-Host "✅ APK built! Check build/app/outputs/flutter-apk/" -ForegroundColor Green
    }
    "4" {
        Write-Host "💻 Opening PowerShell with Flutter ready..." -ForegroundColor Green
    }
    default {
        Write-Host "Invalid choice. Opening PowerShell with Flutter ready..." -ForegroundColor Yellow
    }
}