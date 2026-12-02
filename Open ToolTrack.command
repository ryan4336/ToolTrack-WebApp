#!/bin/bash

# This file starts ToolTrack and opens it in the default browser.
# Use this if ToolTrack is not already running.

# Navigate to the folder containing this script
# $0 references the script and dirname gets its folder path
cd "$(dirname "$0")"

# Start the Docker container
# Exit the script if the command fails
docker compose up -d || exit 1

# Wait 5 seconds to give the application time to start
sleep 5

# Open ToolTrack in the default web browser
open http://localhost:5001