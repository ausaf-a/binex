#!/bin/env python
from ae64 import AE64
from pwn import *



with open('works.bin', 'rb') as f: 
    shellcode = f.read()

enc_shellcode = AE64().encode(shellcode, 'rdx', 0)
encoded = enc_shellcode.decode('latin-1')
print(encoded)
