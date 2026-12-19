@echo off
setlocal EnableExtensions
 title EnhancementX - blehtest uploader

rem Fixed destination: no owner prompt required.
set "REPO_URL=https://github.com/enhancementx/blehtest.git"
set "SOURCE=%~dp0"
set "WORK=%TEMP%\blehtest-upload-%RANDOM%-%RANDOM%"

where git >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Git for Windows was not found.
    echo Install it from https://git-scm.com/download/win and run this again.
    pause
    exit /b 1
)

where powershell.exe >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Windows PowerShell was not found. This uploader needs PowerShell for file copying.
    pause
    exit /b 1
)

echo.
echo Repository: %REPO_URL%
echo Source folder: %SOURCE%
echo.
echo Cloning repository...
git clone "%REPO_URL%" "%WORK%"
if errorlevel 1 goto clone_failed

rem A brand-new empty GitHub repository has no branch/commit yet.
git -C "%WORK%" rev-parse --verify HEAD >nul 2>nul
if errorlevel 1 (
    git -C "%WORK%" switch -c main
    if errorlevel 1 goto sync_failed
)

echo.
echo Copying project files (remote-only files are preserved; .git is excluded)...
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; $src=$env:SOURCE; $dst=$env:WORK; Get-ChildItem -LiteralPath $src -Force | Where-Object { $_.Name -ne '.git' } | Copy-Item -Destination $dst -Recurse -Force -ErrorAction Stop; exit 0"
if errorlevel 1 goto sync_failed

echo.
echo Staging changes...
git -C "%WORK%" add -A
git -C "%WORK%" diff --cached --quiet
if not errorlevel 1 goto nothing_to_commit

echo.
echo Creating commit...
git -C "%WORK%" -c user.name="enhancementx" -c user.email="enhancementx@users.noreply.github.com" commit -m "Sync project files"
if errorlevel 1 goto sync_failed

echo.
echo Pushing to GitHub...
git -C "%WORK%" push -u origin HEAD
if errorlevel 1 goto push_failed

echo.
echo [SUCCESS] Project files were pushed to:
echo %REPO_URL%
rmdir /s /q "%WORK%" >nul 2>nul
pause
exit /b 0

:nothing_to_commit
echo.
echo [OK] The repository already matches these files. Nothing needed uploading.
rmdir /s /q "%WORK%" >nul 2>nul
pause
exit /b 0

:clone_failed
echo.
echo [ERROR] Could not clone %REPO_URL%.
echo Check your internet connection and repository access.
echo If GitHub asks you to sign in, complete the Git Credential Manager/browser sign-in.
echo The owner is already set to enhancementx; this script will not ask for it.
rmdir /s /q "%WORK%" >nul 2>nul
pause
exit /b 1

:push_failed
echo.
echo [ERROR] Git could not push to GitHub.
echo Check that you are signed in with an account that has write access to enhancementx/blehtest.
echo GitHub authentication is separate from the repository owner name.
echo Temporary working copy kept at:
echo %WORK%
pause
exit /b 1

:sync_failed
echo.
echo [ERROR] File copy or commit failed. Temporary working copy kept at:
echo %WORK%
pause
exit /b 1
