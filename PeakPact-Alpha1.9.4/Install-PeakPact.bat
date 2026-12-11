@echo off
setlocal EnableExtensions
title Peak Pact Setup
chcp 65001 >nul

set "INSTALL=%LOCALAPPDATA%\PeakPact"
set "SRC=%~dp0"

echo.
echo   PEAK PACT install
echo.

if not exist "%SRC%game\peak-pact.html" if not exist "%SRC%peak-pact.html" (
  echo ERROR: peak-pact.html not found
  timeout /t 3 >nul
  exit /b 1
)

if not exist "%INSTALL%" mkdir "%INSTALL%"
if not exist "%INSTALL%\game" mkdir "%INSTALL%\game"

echo [1/3] Copy files...
if exist "%SRC%game\peak-pact.html" xcopy /E /Y /Q "%SRC%game\*" "%INSTALL%\game\" >nul
if exist "%SRC%peak-pact.html" copy /Y "%SRC%peak-pact.html" "%INSTALL%\game\peak-pact.html" >nul
if exist "%SRC%peak-pact-theme.m4a" copy /Y "%SRC%peak-pact-theme.m4a" "%INSTALL%\game\" >nul
if exist "%SRC%horror-loop.m4a" copy /Y "%SRC%horror-loop.m4a" "%INSTALL%\game\" >nul
if exist "%SRC%peak-pact.ico" copy /Y "%SRC%peak-pact.ico" "%INSTALL%\" >nul
if exist "%SRC%game\peak-pact.ico" copy /Y "%SRC%game\peak-pact.ico" "%INSTALL%\" >nul
if exist "%SRC%PeakPact.vbs" copy /Y "%SRC%PeakPact.vbs" "%INSTALL%\PeakPact.vbs" >nul
if exist "%SRC%PeakPact.bat" copy /Y "%SRC%PeakPact.bat" "%INSTALL%\" >nul
if exist "%SRC%Create-Shortcut.vbs" copy /Y "%SRC%Create-Shortcut.vbs" "%INSTALL%\" >nul

echo [2/3] Unblock + shortcut...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ChildItem -LiteralPath $env:LOCALAPPDATA\PeakPact -Recurse -ErrorAction SilentlyContinue | Unblock-File -ErrorAction SilentlyContinue" >nul 2>&1
cscript //nologo "%INSTALL%\Create-Shortcut.vbs" >nul 2>&1

echo [3/3] Start game...
start "" wscript.exe //nologo "%INSTALL%\PeakPact.vbs"

echo Done. Shortcut: Peak Pact
timeout /t 2 >nul
exit /b 0
