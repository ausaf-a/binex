#!/bin/bash
# Extract the bytes between INT3 and next function
objdump -d /home/ausaf/dev/binex/lab2-shellcode/bomb | grep -A 50 "40202a"
