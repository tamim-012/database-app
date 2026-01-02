@echo off
echo ============================================
echo   VERCEL DEPLOYMENT - STEP BY STEP
echo ============================================
echo.

echo [STEP 1] Checking Node.js...
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is not installed!
    echo Please install from: https://nodejs.org/
    pause
    exit /b 1
)
echo ✓ Node.js found
echo.

echo [STEP 2] Installing dependencies...
call npm install
if errorlevel 1 (
    echo ERROR: npm install failed!
    echo Trying with legacy peer deps...
    call npm install --legacy-peer-deps
    if errorlevel 1 (
        echo ERROR: Still failed. Please check your internet connection.
        pause
        exit /b 1
    )
)
echo ✓ Dependencies installed
echo.

echo [STEP 3] Installing Vercel CLI...
call npm install -g vercel
if errorlevel 1 (
    echo ERROR: Vercel CLI installation failed!
    echo Trying with force flag...
    call npm install -g vercel --force
    if errorlevel 1 (
        echo ERROR: Still failed. Please check your internet connection.
        pause
        exit /b 1
    )
)
echo ✓ Vercel CLI installed
echo.

echo [STEP 4] Building web version...
call npm run build:web
if errorlevel 1 (
    echo ERROR: Build failed!
    echo Please check the error message above.
    pause
    exit /b 1
)
echo ✓ Web build successful
echo.

echo [STEP 5] Deploying to Vercel...
echo.
echo IMPORTANT: 
echo - If not logged in, browser will open for login
echo - Follow the prompts in terminal
echo - Press Enter for default options
echo.
pause

call vercel --prod

echo.
echo ============================================
echo   DEPLOYMENT COMPLETE!
echo ============================================
echo.
echo Check the URL above - your app should be live!
echo.
pause

