#!/usr/bin/env python3

import csv
import glob
import sys

# output file path passed from bash
outfile = sys.argv[1]

files = sorted(glob.glob("output/pcaps/scan-*.csv"))

if not files:
    print("No scan results found. Run scan first.")
    sys.exit(1)

csv_file = files[-1]

aps = []

with open(csv_file, newline='', encoding='utf-8', errors='ignore') as f:
    reader = csv.reader(f)
    for row in reader:

        if len(row) < 14 or row[0] == "BSSID":
            continue

        try:
            power = int(row[8].strip())
        except:
            continue

        aps.append((
            row[0].strip(),   # bssid
            row[3].strip(),   # channel
            power,
            row[5].strip(),   # enc
            row[13].strip()   # essid
        ))

if not aps:
    print("No APs found. Run scan longer.")
    sys.exit(1)

aps.sort(key=lambda x: x[2], reverse=True)

print("\nDetected Targets:\n")

for i, ap in enumerate(aps):
    print(f"[{i}] {ap[4]} | {ap[0]} | CH {ap[1]} | PWR {ap[2]} | {ap[3]}")

# ---- SAFE INPUT LOOP ----
while True:
    choice = input("\nSelect target #: ").strip()

    if not choice.isdigit():
        print("Invalid number.")
        continue

    idx = int(choice)

    if idx < 0 or idx >= len(aps):
        print("Out of range.")
        continue

    # write ONLY the result for bash
    with open(outfile, "w") as f:
        f.write(f"{aps[idx][0]},{aps[idx][1]}")

    break

