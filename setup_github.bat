@echo off
REM Setup script for uploading test repository to GitHub (Windows)

echo ==========================================
echo GitHub Repository Setup Script
echo ==========================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo Error: git is not installed
    echo Please install git first: https://git-scm.com/downloads
    exit /b 1
)

REM Get GitHub username
set /p GITHUB_USERNAME="Enter your GitHub username: "

if "%GITHUB_USERNAME%"=="" (
    echo Error: GitHub username is required
    exit /b 1
)

echo.
echo GitHub username: %GITHUB_USERNAME%
echo Repository will be created at: https://github.com/%GITHUB_USERNAME%/user-service
echo.

REM Update defect files
echo Updating defect files with your GitHub username...

powershell -Command "(Get-Content defects\defect_null_email.json) -replace 'YOUR-USERNAME', '%GITHUB_USERNAME%' | Set-Content defects\defect_null_email.json"
echo Updated defects/defect_null_email.json

powershell -Command "(Get-Content defects\defect_phone_validation.json) -replace 'YOUR-USERNAME', '%GITHUB_USERNAME%' | Set-Content defects\defect_phone_validation.json"
echo Updated defects/defect_phone_validation.json

powershell -Command "(Get-Content defects\defect_negative_age.json) -replace 'YOUR-USERNAME', '%GITHUB_USERNAME%' | Set-Content defects\defect_negative_age.json"
echo Updated defects/defect_negative_age.json

echo.
echo Initializing git repository...

REM Initialize git if not already initialized
if not exist .git (
    git init
    echo Git repository initialized
) else (
    echo Git repository already exists
)

REM Add all files
git add .
echo Files staged

REM Commit
git commit -m "Initial commit: User service with intentional bugs for testing"
echo Changes committed

REM Rename branch to main
git branch -M main
echo Branch renamed to main

REM Add remote
set REMOTE_URL=https://github.com/%GITHUB_USERNAME%/user-service.git
git remote | findstr origin >nul
if errorlevel 1 (
    git remote add origin %REMOTE_URL%
    echo Remote added
) else (
    git remote set-url origin %REMOTE_URL%
    echo Remote URL updated
)

echo.
echo ==========================================
echo Setup Complete!
echo ==========================================
echo.
echo Next steps:
echo.
echo 1. Create the repository on GitHub:
echo    Go to: https://github.com/new
echo    Repository name: user-service
echo    Do NOT initialize with README
echo.
echo 2. Push the code:
echo    git push -u origin main
echo.
echo 3. Enable GitHub Actions:
echo    Go to: https://github.com/%GITHUB_USERNAME%/user-service/actions
echo    Click 'I understand my workflows, go ahead and enable them'
echo.
echo 4. Test the autonomous agent:
echo    cd ..
echo    set GITHUB_TOKEN=ghp_your_token_here
echo    defect-to-pr --input my-repo/defects/defect_null_email.json --verbose
echo.
echo For detailed instructions, see SETUP_INSTRUCTIONS.md
echo.
pause
