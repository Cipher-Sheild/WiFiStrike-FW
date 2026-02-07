#!/bin/bash

OUTPUT_DIR="output/pcaps"
SCAN_FILE="$OUTPUT_DIR/scan"

mkdir -p "$OUTPUT_DIR"

echo
echo "[*] Starting wireless scan"
echo "[*] Press CTRL+C when you have identified your target"
echo "[*] Results will be saved and summarized automatically"
echo

read -p "Monitor interface (leave empty to auto-detect): " iface

if [[ -z "$iface" ]]; then
  iface=$(iw dev | awk '
  /Interface/ {i=$2}
  /type monitor/ {print i}
  ' | head -n 1)
fi

if [[ -z "$iface" ]]; then
  echo "[-] No monitor interface found"
  exit 1
fi

airodump-ng "$iface" \
  --write "$SCAN_FILE" \
  --output-format csv

echo
echo "[*] Scan stopped. Parsing results..."
echo

CSV_FILE="${SCAN_FILE}-01.csv"

if [[ ! -f "$CSV_FILE" ]]; then
  echo "[-] No scan results found"
  exit 1
fi

# Display parsed AP table
awk -F',' '
BEGIN {
  printf "%-20s %-4s %-6s %-6s %-20s\n", "BSSID", "CH", "PWR", "ENC", "ESSID"
  print "-------------------------------------------------------------------"
}
NR > 2 && $1 !~ /Station MAC/ && length($1) == 17 {
  printf "%-20s %-4s %-6s %-6s %-20s\n", $1, $4, $9, $6, $14
}
' "$CSV_FILE"

