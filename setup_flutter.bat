@echo off
echo Setting up Flutter environment...

REM Try common Flutter installation paths
set FLUTTER_PATHS=C:\flutter\bin;C:\src\flutter\bin;C:\tools\flutter\bin;C:\Users\%USERNAME%\flutter\bin;C:\Users\%USERNAME%\OneDrive\Desktop\flutter\bin;C:\Users\%USERNAME%\AppData\Local\flutter\bin

for %%p in (%FLUTTER_PATHS:;= %) do (
    if exist "%%p\flutter.bat" (
        echo Found Flutter at: %%p
        set PATH=%%p;%PATH%
        goto :found
    )
)

echo Flutter not found in common locations. Please check your Flutter installation.
pause
exit /b 1

:found
echo Flutter environment set up successfully!
echo Available commands:
echo   flutter devices     - List connected devices
echo   flutter run         - Run on default device
echo   flutter run -d chrome - Run on Chrome
echo.
cmd /k