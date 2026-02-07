#!/usr/bin/env python3

import subprocess
import sys

if len(sys.argv) != 2:
    print("Usage: python3 convert_cap.py <file.cap>")
    sys.exit(1)

cap = sys.argv[1]
out = cap.replace(".cap", ".hc22000")

subprocess.run(["hcxpcapngtool", "-o", out, cap])
print(f"[+] Converted: {out}")
