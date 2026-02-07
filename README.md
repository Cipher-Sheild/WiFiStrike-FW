# WiFiStrike-FW

<p align="center">
  <b>Wireless Penetration Testing Framework</b><br>
  Modular • Automated • Professional • Red-Team Ready
</p>

---

## 🔥 Overview

**WiFiStrike-FW** WiFiStrike-FW is a modular wireless penetration testing framework designed to automate WPA/WPA2 security assessments using the Aircrack-ng toolchain.

It streamlines the entire attack lifecycle — reconnaissance, monitor mode setup, access point discovery, handshake capture, deauthentication, and offline password cracking — into a clean, interactive command-line interface.

Built for red teamers, pentesters, and security learners, the framework emphasizes repeatability, automation, and professional workflow rather than scattered manual commands.

It standardizes the entire process:

```
Recon → Monitor → Scan → Capture → Deauth → Crack → Cleanup
```

Designed for:
- Red Teamers
- Pentesters
- Security Students
- OSINT / Wireless Labs

---

## ✨ Features

- Modular attack architecture
- Monitor mode automation
- Target discovery
- Interactive AP selection
- WPA handshake capture
- Optional live deauthentication
- Offline cracking via Aircrack-ng
- Clean CLI dashboard
- Logging support
- Reproducible methodology

---

## 🖥️ Interface

```
██╗    ██╗██╗███████╗██╗███████╗████████╗██████╗ ██╗██╗  ██╗███████╗
██║    ██║██║██╔════╝██║██╔════╝╚══██╔══╝██╔══██╗██║██║ ██╔╝██╔════╝
██║ █╗ ██║██║█████╗  ██║███████╗   ██║   ██████╔╝██║█████╔╝ █████╗
██║███╗██║██║██╔══╝  ██║╚════██║   ██║   ██╔══██╗██║██╔═██╗ ██╔══╝
╚███╔███╔╝██║██║     ██║███████║   ██║   ██║  ██║██║██║  ██╗███████╗
 ╚══╝╚══╝ ╚═╝╚═╝     ╚═╝╚══════╝   ╚═╝   ╚═╝  ╚═╝╚═╝╚═╝  ╚═╝╚══════╝
```

---

## 🧠 Workflow

### 1. Enable monitor mode
### 2. Scan targets
### 3. Select AP
### 4. Capture handshake
### 5. (Optional) Deauth
### 6. Crack password offline

---

## 📂 Project Structure

```
WiFiStrike-FW/
├── wifi-strike.sh
├── modules/
│   ├── scan_targets.sh
│   ├── capture_handshake.sh
│   ├── deauth_attack.sh
│   ├── crack_handshake.sh
│   ├── cleanup.sh
│   └── ...
├── utils/
├── output/
│   ├── handshakes/
│   ├── pcaps/
│   └── logs/
└── README.md
```

---

## ⚙️ Installation

### Requirements

- Linux (Kali/Parrot/Ubuntu)
- Aircrack-ng suite
- Bash
- Python3

### Install dependencies

```bash
sudo apt update
sudo apt install aircrack-ng
```

---

## 🚀 Usage

### Launch

```bash
sudo ./wifi-strike.sh
```

### Steps

```
2 → Enable monitor
3 → Scan
4 → Capture handshake
5 → Deauth (optional)
6 → Crack
```

---

## 🧩 Modules

| Module | Description |
|-------|-------------|
| check_adapter | Adapter capability validation |
| monitor_mode | Enable/disable monitor |
| scan_targets | Discover APs/clients |
| capture_handshake | Capture WPA handshake |
| deauth_attack | Force reauthentication |
| crack_handshake | Offline cracking |
| cleanup | Restore system |

---

## 📊 Outputs

```
output/
├── handshakes/   → .cap files
├── pcaps/        → scans
└── logs/         → activity logs
```

---

## ⚠️ Legal Notice

This project is for **educational and authorized testing only**.

Do not attack networks you do not own or have explicit permission to test.

The author is not responsible for misuse.

---

## 🛣️ Roadmap

- [ ] Auto handshake detection
- [ ] Client selection UI
- [ ] Auto cracking
- [ ] Reporting system
- [ ] TUI dashboard
- [ ] WPA3 support

---

## 🤝 Contributing

Pull requests welcome.

```
git fork → branch → commit → PR
```

---

## 📜 License

MIT License

---

## 👤 Author

Cipher-Sheild  
GitHub: https://github.com/Cipher-Sheild

