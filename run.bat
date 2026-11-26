@echo off
title Blood Donor Finder System - Launcher
cls
echo ========================================================
echo        Blood Donor Finder System Bangladesh
echo ========================================================
echo.
echo Select an option to run:
echo   [1] Run Full Next.js Web App (http://localhost:3000)
echo   [2] Open Standalone HTML Donor Directory in Browser
echo   [3] Seed / Add 100 More Donors
echo   [4] Exit
echo.
set /p choice="Enter choice [1-4] (default 1): "
if "%choice%"=="" set choice=1

if "%choice%"=="1" goto run_app
if "%choice%"=="2" goto run_html
if "%choice%"=="3" goto run_seed
if "%choice%"=="4" goto exit_app

:run_app
echo.
echo Starting Next.js Dev Server...
echo Opening http://localhost:3000 in your browser...
cd /d "%~dp0BloodBank"
start "" http://localhost:3000
npm.cmd run dev
goto end

:run_html
echo.
echo Opening index.html in your default web browser...
start "" "%~dp0index.html"
goto end

:run_seed
echo.
echo Adding 100 more random blood group donors...
cd /d "%~dp0"
node BloodBank/scripts/add-100-users.mjs
node BloodBank/scripts/sync-all-donors.mjs
node BloodBank/scripts/generate-html-page.mjs
echo Done! Press any key to return to menu...
pause >nul
goto end

:exit_app
exit

:end
