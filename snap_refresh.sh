#!/bin/bash

# Check for available updates
export LANG=C
updates=$(snap refresh --list)

# If updates are available, run refresh with sudo
if [[ -n "$updates" && "$updates" != "All snaps up to date." ]]; then
    echo "Updates available. Refreshing snaps..."
    gnome-terminal -- snap refresh
else
    echo "No snap updates available."
fi
