#!/bin/bash

# This file builds and starts ToolTrack
# Run this during the initial installation only

# Navigate to the folder containing this script
# $0 references the script and dirname gets its folder path
cd "$(dirname "$0")"

# Build the Docker image and start the container
docker compose up --build -d