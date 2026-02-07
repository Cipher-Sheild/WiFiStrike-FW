#!/bin/bash

read -p "Interface (e.g wlan0): " iface
airmon-ng check kill
airmon-ng start $iface
echo "[+] Monitor mode enabled"
