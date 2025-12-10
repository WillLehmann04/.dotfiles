#!/bin/bash

# Kill any running instance of waybar
pkill -x waybar

# Wait a moment to ensure the process is terminated
sleep 1

# Start a new instance of waybar
waybar &
