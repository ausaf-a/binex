#!/usr/bin/env python3 -u

import io
import os
import sys

# NOTE: Don't modify this file


TARGET_STRING = b'ROP_ATTACK_SUCCESS'
PROG = '/home/lab06/puzzle/vuln'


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


if __name__ == '__main__':
    print(f'Your mission is to make a ROP chain that prints "{TARGET_STRING.decode()}"')
    payload = readline(sys.stdin.buffer)
    r, w = os.pipe()
    pid = os.fork()

    if pid:  # parent
        os.close(w)
        r = os.fdopen(r, 'rb', 0)
        write_and_flush(sys.stdout.buffer, readline(r))
        line = readline(r).strip()
        write_and_flush(sys.stdout.buffer, line + b'\n')
        if line == TARGET_STRING:
            os.setreuid(os.geteuid(), os.geteuid())
            os.system('/bin/cat /proc/flag')
        else:
            print('Failed...')
        os.waitpid(pid, 0)
        r.close()

    else:  # child
        os.close(r)
        os.dup2(w, 1)
        os.setreuid(os.getuid(), os.getuid())
        os.execve(PROG, [PROG, payload], {})
