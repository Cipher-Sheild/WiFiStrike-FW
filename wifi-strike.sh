#!/bin/bash

############################################################
# WiFiStrike-FW – Wireless Pentesting Framework
############################################################

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
UTILS_DIR="$BASE_DIR/utils"
MODULES_DIR="$BASE_DIR/modules"
OUTPUT_DIR="$BASE_DIR/output"
LOG_DIR="$OUTPUT_DIR/logs"

mkdir -p "$LOG_DIR"

############################################################
# Colors
############################################################
RED="\033[1;31m"
GREEN="\033[1;32m"
CYAN="\033[1;36m"
YELLOW="\033[1;33m"
RESET="\033[0m"

############################################################
# Root check
############################################################
if [[ $EUID -ne 0 ]]; then
  echo -e "${RED}[!] Run this framework as root${RESET}"
  exit 1
fi

############################################################
# Logging fallback
############################################################
log() { echo -e "${CYAN}[*] $1${RESET}"; }

############################################################
# Dependency check
############################################################
check_deps() {
  for cmd in airmon-ng airodump-ng aireplay-ng aircrack-ng iw; do
    command -v $cmd >/dev/null 2>&1 || {
      echo -e "${RED}[!] Missing dependency: $cmd${RESET}"
      exit 1
    }
  done
}

############################################################
# Detect monitor interface
############################################################
get_monitor() {
  if [[ -f "$UTILS_DIR/get_monitor_iface.sh" ]]; then
    bash "$UTILS_DIR/get_monitor_iface.sh"
  fi
}

############################################################
# Banner
############################################################
banner() {
  clear
  echo -e "${CYAN}"
  cat << "EOF"
██╗    ██╗██╗███████╗██╗███████╗████████╗██████╗ ██╗██╗  ██╗███████╗
██║    ██║██║██╔════╝██║██╔════╝╚══██╔══╝██╔══██╗██║██║ ██╔╝██╔════╝
██║ █╗ ██║██║█████╗  ██║███████╗   ██║   ██████╔╝██║█████╔╝ █████╗
██║███╗██║██║██╔══╝  ██║╚════██║   ██║   ██╔══██╗██║██╔═██╗ ██╔══╝
╚███╔███╔╝██║██║     ██║███████║   ██║   ██║  ██║██║██║  ██╗███████╗
 ╚══╝╚══╝ ╚═╝╚═╝     ╚═╝╚══════╝   ╚═╝   ╚═╝  ╚═╝╚═╝╚═╝  ╚═╝╚══════╝
EOF
  echo -e "${RESET}"
  echo -e "${GREEN}               WiFiStrike-FW v2.0${RESET}"
  echo -e "${YELLOW}          Wireless Pentest Framework By Cipher-Sheild${RESET}"
  echo
}

############################################################
# Status panel
############################################################
status_panel() {
  MON_IFACE=$(get_monitor)

  echo -e "${CYAN}--------------------------------------------------${RESET}"
  printf "%-15s : %s\n" "Project Dir" "$BASE_DIR"
  printf "%-15s : %s\n" "Monitor IF" "${MON_IFACE:-Not enabled}"
  printf "%-15s : %s\n" "Logs" "$LOG_DIR"
  printf "%-15s : %s\n" "Github" "https://github.com/Cipher-Sheild "
  echo -e "${CYAN}--------------------------------------------------${RESET}"
  echo
}

############################################################
# Pause helper
############################################################
pause() {
  read -p "Press Enter to continue..."
}

############################################################
# Run module safely
############################################################
run_module() {
  bash "$MODULES_DIR/$1"
}

############################################################
# Menu
############################################################
menu() {
  echo -e "${GREEN}1)${RESET} Check Adapter Capabilities"
  echo -e "${GREEN}2)${RESET} Enable Monitor Mode"
  echo -e "${GREEN}3)${RESET} Scan Wireless Targets"
  echo -e "${GREEN}4)${RESET} Capture WPA Handshake"
  echo -e "${GREEN}5)${RESET} Deauthenticate Client"
  echo -e "${GREEN}6)${RESET} Crack Handshake (Offline)"
  echo -e "${GREEN}7)${RESET} Cleanup & Exit"
  echo
}

############################################################
# Main
############################################################
check_deps

while true; do
  banner
  status_panel
  menu

  read -e -p "Select option (or q to quit): " choice
  echo

  case $choice in
    1) run_module check_adapter.sh ;;
    2) run_module monitor_mode.sh ;;
    3) run_module scan_targets.sh ;;
    4) run_module capture_handshake.sh ;;
    5) run_module deauth_attack.sh ;;
    6) run_module crack_handshake.sh ;;
    7|q|Q)
        run_module cleanup.sh
        echo -e "${GREEN}Goodbye.${RESET}"
        exit 0
        ;;
    *)
        echo -e "${RED}[!] Invalid selection${RESET}"
        ;;
  esac

  pause
done

