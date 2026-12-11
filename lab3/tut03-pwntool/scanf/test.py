#!/usr/bin/env python3

from pwn import *

context.log_level = 'error'

def to_printable(i):
    if 0x20 <= i < 0x7f:
        return chr(i)
    return '-'

if __name__ == '__main__':

    whitespace = []
    for i in range(256):
        inp = b'AAAA' + p8(i) + b'AAAA'

        p = process('./test')
        p.sendline(inp)
        outp = p.recv().strip()

        pos = outp.rindex(b'41414141')
        if pos == 0:
            whitespace.append(i)

        print(f'{i:02x} {to_printable(i)} {inp.hex()} -> {outp.decode("ascii")} ({pos})')

    print(f'> whitespace chars:', ', '.join(f'{c:02x}' for c in whitespace))
