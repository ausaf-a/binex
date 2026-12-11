#!/bin/bash
gcc -m64 -c -o stage2.o stage2.S
objcopy -S -O binary -j .text stage2.o stage2.bin
rm -rf stage2.o