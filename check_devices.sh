#!/bin/bash
echo "🔍 GenKart Device Detection Script"
echo "================================="

# Check for ADB (Android Debug Bridge)
if command -v adb &> /dev/null; then
    echo "✅ ADB found - checking Android devices..."
    adb devices -l
    echo ""
else
    echo "❌ ADB not found - install Android SDK Platform Tools"
    echo ""
fi

# Check for Chrome
if command -v chrome &> /dev/null || command -v google-chrome &> /dev/null; then
    echo "✅ Chrome browser available for desktop testing"
else
    echo "ℹ️  Chrome not found in PATH (may still work via VS Code)"
fi

echo ""
echo "🚀 To run GenKart:"
echo "   Desktop: flutter run -d chrome"
echo "   Mobile:  flutter run"
echo "   VS Code: Use Debug Panel (Ctrl+Shift+D)"