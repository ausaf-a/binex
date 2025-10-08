#!/usr/bin/env python3
from pwn import *
import time

binary = "/home/lab04/ssp/target"
context.binary = binary

N = 10  # number of crash attempts
payload = b"A" * 300

start = time.time()
for i in range(N):
    p = process(binary)
    p.sendline(payload)
    p.wait()  # wait for crash/exit
    p.close()
end = time.time()

rate = N / (end - start)
print(f"Attempts per second: {rate:.2f}")
