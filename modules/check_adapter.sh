#!/bin/bash

echo "[*] Detecting wireless interfaces..."
iw dev | grep Interface

read -p "Enter interface name: " iface

echo "[*] Supported modes:"
iw list | grep -A 10 "Supported interface modes"

echo "[*] Testing packet injection..."
aireplay-ng --test $iface
