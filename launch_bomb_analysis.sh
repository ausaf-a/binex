#!/bin/bash
# Launch bomb analysis with pwndbg and full symbol support

echo "[+] Starting bomb analysis with comprehensive symbol support..."
echo "[+] Loading bomb with all function labels and analysis helpers"
echo ""

cd /home/ausaf/dev/binex/lab2-shellcode

# Launch pwndbg with our comprehensive symbol script
pwndbg ./bomb -ex "source ../bomb_symbols.gdb" -ex "set confirm off"
