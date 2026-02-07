#!/bin/bash

airmon-ng stop wlan0mon 2>/dev/null
service NetworkManager restart
echo "[+] Network restored"
