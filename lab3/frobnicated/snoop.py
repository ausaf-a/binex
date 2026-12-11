#!/usr/bin/env python3


from pwn import * 

x0 = cyclic(length=1000)
frobbed = b'' 

for c in x0: 
    frobbed += c ^ 0x42

with open('fuzz.bin', 'wb') as f: 
    f.write(frobbed)


