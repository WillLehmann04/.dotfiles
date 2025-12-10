#!/bin/bash

# Check if NordVPN is connected
vpn_status=$(nordvpn status | grep -i "Status" | awk '{print $2}')

# If connected, get the current server (for AUS servers)
if [[ "$vpn_status" == "Connected" ]]; then
    # Get the server name and check if it's an Australian server
    server=$(nordvpn status | grep -i "Server" | cut -d ":" -f2 | xargs)
    echo "$server"
else
    echo "Disconnected"
fi
