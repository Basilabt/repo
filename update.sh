#!/bin/bash
cd "$(dirname "$0")"
echo "[+] Scanning tweaks in debs/ folder..."
dpkg-scanpackages -m ./debs /dev/null > Packages
echo "[+] Compressing indexes for Sileo..."
bzip2 -f -k Packages
echo "[+] Done! Ready to push to GitHub."
