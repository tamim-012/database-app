@echo off
echo ====================================
echo Vercel Deployment Script
echo ====================================
echo.

echo [1/5] Installing dependencies...
call npm install
if errorlevel 1 (
    echo Error: npm install failed!
    pause
    exit /b 1
)

echo.
echo [2/5] Installing Vercel CLI...
call npm install -g vercel
if errorlevel 1 (
    echo Error: Vercel CLI installation failed!
    pause
    exit /b 1
)

echo.
echo [3/5] Building web version...
call npm run build:web
if errorlevel 1 (
    echo Error: Build failed!
    pause
    exit /b 1
)

echo.
echo [4/5] Deploying to Vercel...
echo Please follow the prompts...
call vercel --prod

echo.
echo [5/5] Deployment complete!
echo.
echo Your app should be live now!
echo Check the URL provided above.
echo.
pause

