@echo off
echo Starting Flutter Firebase App...
echo.

echo Step 1: Getting dependencies...
flutter pub get
if %errorlevel% neq 0 (
    echo Error getting dependencies!
    pause
    exit /b 1
)

echo.
echo Step 2: Checking for issues...
flutter analyze
if %errorlevel% neq 0 (
    echo Warning: Some analysis issues found, but continuing...
)

echo.
echo Step 3: Running the app...
flutter run
if %errorlevel% neq 0 (
    echo Error running the app!
    pause
    exit /b 1
)

pause
