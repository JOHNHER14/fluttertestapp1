@echo off
echo Building Flutter Expandable Web App...
echo.

REM Check if Flutter is installed
flutter --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Flutter is not installed or not in PATH
    echo Please install Flutter from https://flutter.dev/docs/get-started/install
    pause
    exit /b 1
)

REM Get dependencies
echo Installing dependencies...
flutter pub get
if errorlevel 1 (
    echo ERROR: Failed to get dependencies
    pause
    exit /b 1
)

REM Build for web
echo.
echo Building for web (release mode)...
flutter build web --release
if errorlevel 1 (
    echo ERROR: Build failed
    pause
    exit /b 1
)

echo.
echo Build completed successfully!
echo Files are in build/web/ directory
echo.

REM Ask if user wants to deploy to Firebase
set /p deploy="Do you want to deploy to Firebase? (y/n): "
if /i "%deploy%"=="y" (
    echo.
    echo Deploying to Firebase...
    firebase deploy
    if errorlevel 1 (
        echo ERROR: Firebase deployment failed
        echo Make sure you have Firebase CLI installed and are logged in
        echo Run: npm install -g firebase-tools
        echo Run: firebase login
        pause
        exit /b 1
    )
    echo.
    echo Deployment completed successfully!
) else (
    echo.
    echo Skipping Firebase deployment.
    echo To deploy later, run: firebase deploy
)

echo.
echo To test locally, you can run: flutter run -d chrome
echo.
pause
