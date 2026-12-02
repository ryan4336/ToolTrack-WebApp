@echo off

REM This file starts ToolTrack and opens it in the default browser.
REM Use this if ToolTrack is not already running.

REM Navigate to the folder containing this batch file
REM /d allows the drive letter to change if needed
REM %~dp0 gets the drive and folder path of this batch file
cd /d "%~dp0"

REM Start the Docker container in the background
docker compose up -d

REM Check if the previous command failed. If an error occurred pause and exit the script.
if errorlevel 1 (
    pause
    exit /b 1
)

REM Wait 5 seconds to give the application time to start
REM /nobreak keeps the wait from being skipped by pressing a key
REM >nul hides the countdown from the user
timeout /t 5 /nobreak >nul

REM Open ToolTrack in the default web browser
start http://localhost:5001