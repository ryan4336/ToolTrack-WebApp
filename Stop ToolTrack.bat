@echo off

REM This file stops ToolTrack without removing the Docker container

REM Navigate to the folder containing this batch file
REM /d allows the drive letter to change if needed
REM %~dp0 gets the drive and folder path of this batch file
cd /d "%~dp0"

REM Stop the running Docker container
docker compose stop

REM Keep the command window open so the user can see the results
pause