#!/bin/bash

# This file stops ToolTrack without removing the Docker container

# Navigate to the folder containing this script
# $0 references the script and dirname gets its folder path
cd "$(dirname "$0")"

# Stop the running Docker container
docker compose stop