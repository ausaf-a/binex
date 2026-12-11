#!/bin/bash
gcc -m32 -I /usr/include/x86_64-linux-gnu -c -o shellcode.o shellcode.S
objcopy -S -O binary -j .text shellcode.o shellcode.bin
rm -rf shellcode.o
gcc -m32 -I /usr/include/x86_64-linux-gnu -c -o readflag.o readflag.S
objcopy -S -O binary -j .text readflag.o readflag.bin
rm -rf readflag.o
