@echo off

REM This file builds and starts ToolTrack
REM Run this during the initial installation only

REM Navigate to the folder containing this batch file
REM /d allows the drive letter to change if needed
REM %~dp0 gets the drive and folder path of this batch file
cd /d "%~dp0"

REM Build the Docker image and start the container
docker compose up --build -d

REM Keep the command window open so the user can check for errors
pause