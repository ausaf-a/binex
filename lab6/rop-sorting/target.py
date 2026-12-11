#!/usr/bin/env python3 -u

import io
import os
import random
import sys
from typing import List


NUM_NUMBERS = 8
RANGE = 256

PROG = "/home/lab06/rop-sorting/vuln"


def readline(reader: io.BufferedIOBase) -> bytes:
    out = bytearray()
    read = b'x'
    while read:
        read = reader.read(1)
        out.extend(read)
        if read == b'\n':
            break
    return bytes(out)


def write_and_flush(writer: io.BufferedIOBase, value: bytes) -> None:
    writer.write(value)
    writer.flush()


def generate_list() -> List[int]:
    while True:
        L = [random.randrange(RANGE) for _ in range(NUM_NUMBERS)]
        if any(L[i] > L[i+1] for i in range(len(L)-1)):
            return L


def sorted_string(L: List[int]) -> str:
    return f'[{", ".join(f"{x:4d}" for x in sorted(L))}]'


if __name__ == '__main__':
    print('Sort by ROP')

    r1, w1 = os.pipe()
    r2, w2 = os.pipe()
    pid = os.fork()

    if pid:  # parent
        os.close(w1)
        os.close(r2)

        r = os.fdopen(r1, 'rb', 0)
        w = os.fdopen(w2, 'wb', 0)

        # print stack
        while True:
            line = readline(r)
            sys.stdout.buffer.write(line)
            if line == b'\n':
                break

        print('Give me a payload')
        payload = readline(sys.stdin.buffer)

        # generate list
        L = generate_list()
        for value in L:
            w.write(f'{value}\n'.encode('ascii'))

        write_and_flush(w, payload + b'\n')

        expected = sorted_string(L).encode('ascii')
        write_and_flush(sys.stdout.buffer, readline(r))
        result = readline(r).strip()
        write_and_flush(sys.stdout.buffer, result + b'\n')
        if result == expected:
            os.setreuid(os.geteuid(), os.geteuid())
            os.system('/bin/cat /proc/flag')
        else:
            print('Failed...')

        os.waitpid(pid, 0)
        r.close()
        w.close()

    else:  # child
        os.close(r1)
        os.close(w2)
        os.dup2(w1, 1)
        os.dup2(r2, 0)
        os.setreuid(os.getuid(), os.getuid())
        os.execve(PROG, [PROG], {})
