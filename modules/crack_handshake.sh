#!/bin/bash

HANDSHAKE_DIR="output/handshakes"
DEFAULT_WORDLIST="/usr/share/wordlists/rockyou.txt"

echo "[*] Aircrack-ng WPA Cracker"
echo

# ------------------------------------------------
# Validate handshake directory
# ------------------------------------------------
if [[ ! -d "$HANDSHAKE_DIR" ]]; then
  echo "No handshake directory found."
  exit 1
fi

# safer than ls (handles spaces safely)
mapfile -t FILES < <(find "$HANDSHAKE_DIR" -maxdepth 1 -type f -name "*.cap" | sort)

if [[ ${#FILES[@]} -eq 0 ]]; then
  echo "No .cap files found in $HANDSHAKE_DIR"
  exit 1
fi

# ------------------------------------------------
# Select capture file
# ------------------------------------------------
echo "Select handshake file:"
select FILE in "${FILES[@]}"; do
  if [[ -n "$FILE" ]]; then
    break
  fi
done

echo
echo "Selected: $FILE"
echo

# ------------------------------------------------
# Wordlist input (interactive + sudo safe)
# ------------------------------------------------
read -e -p "Wordlist path [$DEFAULT_WORDLIST]: " WORDLIST

# use default if blank
WORDLIST=${WORDLIST:-$DEFAULT_WORDLIST}

# -------- FIX: sudo-safe ~ expansion ----------
if [[ "$WORDLIST" == ~* ]]; then
  REAL_HOME=$(eval echo "~${SUDO_USER:-$USER}")
  WORDLIST="${WORDLIST/#\~/$REAL_HOME}"
fi
# ---------------------------------------------

if [[ ! -f "$WORDLIST" ]]; then
  echo "Wordlist not found: $WORDLIST"
  exit 1
fi

echo
echo "[*] Using wordlist: $WORDLIST"
echo

# ------------------------------------------------
# Auto-detect BSSID for faster cracking
# ------------------------------------------------
BSSID=$(aircrack-ng "$FILE" 2>/dev/null | grep -m1 -oE '([0-9A-F]{2}:){5}[0-9A-F]{2}')

echo "[*] Starting aircrack-ng..."
echo

if [[ -n "$BSSID" ]]; then
  echo "[*] Target BSSID detected: $BSSID"
  aircrack-ng -b "$BSSID" -w "$WORDLIST" "$FILE"
else
  aircrack-ng -w "$WORDLIST" "$FILE"
fi

