# CS 6265 — Binary Exploitation

Exploits and writeups for the CS 6265 labs. Each lab has a code folder (`labN/`) and a writeup folder (`writeups/labN/`).

| Lab | Topic | Writeups |
|---|---|---|
| [Lab 1](#lab-1) | Bomb — reverse engineering | 10 |
| [Lab 2](#lab-2) | Shellcode | 10 |
| [Lab 3](#lab-3) | Stack overflows | 10 |
| [Lab 4](#lab-4) | Stack protections (canaries, SSP) | 10 |
| [Lab 5](#lab-5) | Format strings & ASLR | 10 |
| [Lab 6](#lab-6) | Return-oriented programming | 5 |

## Lab 1

Bomb — reverse engineering. Code is in [`lab1/`](lab1/).

| Challenge | Writeup | Code |
|---|---|---|
| bomb101-strcmp | [writeup](writeups/lab1/bomb101-strcmp.md) | [`lab1/`](lab1/) |
| bomb102-funcall | [writeup](writeups/lab1/bomb102-funcall.md) | [`lab1/`](lab1/) |
| bomb103-password | [writeup](writeups/lab1/bomb103-password.md) | [`lab1/`](lab1/) |
| bomb104-quick | [writeup](writeups/lab1/bomb104-quick.md) | [`lab1/`](lab1/) |
| bomb105-jump | [writeup](writeups/lab1/bomb105-jump.md) | [`lab1/`](lab1/) |
| bomb106-binary | [writeup](writeups/lab1/bomb106-binary.md) | [`lab1/`](lab1/) |
| bomb107-array | [writeup](writeups/lab1/bomb107-array.md) | [`lab1/`](lab1/) |
| bomb108-list | [writeup](writeups/lab1/bomb108-list.md) | [`lab1/`](lab1/) |
| bomb109-secret | [writeup](writeups/lab1/bomb109-secret.md) | [`lab1/`](lab1/) |
| bomb110-raspberry | [writeup](writeups/lab1/bomb110-raspberry.md) | [`lab1/`](lab1/) |

## Lab 2

Shellcode. Code is in [`lab2/`](lab2/).

| Challenge | Writeup | Code |
|---|---|---|
| bomb201-readfirst | [writeup](writeups/lab2/bomb201-readfirst.md) | [`lab2/bomb201-readfirst/`](lab2/bomb201-readfirst/) |
| bomb202-objdump | [writeup](writeups/lab2/bomb202-objdump.md) | [`lab2/bomb202-objdump/`](lab2/bomb202-objdump/) |
| bomb203-signal | [writeup](writeups/lab2/bomb203-signal.md) | [`lab2/bomb203-signal/`](lab2/bomb203-signal/) |
| bomb204-minfuck | [writeup](writeups/lab2/bomb204-minfuck.md) | [`lab2/bomb204-minfuck/`](lab2/bomb204-minfuck/) |
| env | [writeup](writeups/lab2/env.md) | [`lab2/env/`](lab2/env/) |
| shellcode-ascii | [writeup](writeups/lab2/shellcode-ascii.md) | [`lab2/shellcode-ascii/`](lab2/shellcode-ascii/) |
| shellcode-min | [writeup](writeups/lab2/shellcode-min.md) | [`lab2/shellcode-min/`](lab2/shellcode-min/) |
| shellcode-poly | [writeup](writeups/lab2/shellcode-poly.md) | [`lab2/shellcode-poly/`](lab2/shellcode-poly/) |
| shellcode32 | [writeup](writeups/lab2/shellcode32.md) | [`lab2/shellcode32/`](lab2/shellcode32/) |
| shellcode64 | [writeup](writeups/lab2/shellcode64.md) | [`lab2/shellcode64/`](lab2/shellcode64/) |

## Lab 3

Stack overflows. Code is in [`lab3/`](lab3/).

| Challenge | Writeup | Code |
|---|---|---|
| argc0 | [writeup](writeups/lab3/argc0.md) | [`lab3/argc0/`](lab3/argc0/) |
| frobnicated | [writeup](writeups/lab3/frobnicated.md) | [`lab3/frobnicated/`](lab3/frobnicated/) |
| jmp-to-env | [writeup](writeups/lab3/jmp-to-env.md) | [`lab3/jmp-to-env/`](lab3/jmp-to-env/) |
| jmp-to-stack | [writeup](writeups/lab3/jmp-to-stack.md) | [`lab3/jmp-to-stack/`](lab3/jmp-to-stack/) |
| jmp-to-where | [writeup](writeups/lab3/jmp-to-where.md) | [`lab3/jmp-to-where/`](lab3/jmp-to-where/) |
| lack-of-four | [writeup](writeups/lab3/lack-of-four.md) | [`lab3/lack-of-four/`](lab3/lack-of-four/) |
| man-strncpy | [writeup](writeups/lab3/man-strncpy.md) | [`lab3/man-strncpy/`](lab3/man-strncpy/) |
| simple-bof | [writeup](writeups/lab3/simple-bof.md) | [`lab3/simple-bof/`](lab3/simple-bof/) |
| unusual-main | [writeup](writeups/lab3/unusual-main.md) | [`lab3/unusual-main/`](lab3/unusual-main/) |
| upside-down | [writeup](writeups/lab3/upside-down.md) | [`lab3/upside-down/`](lab3/upside-down/) |

## Lab 4

Stack protections (canaries, SSP). Code is in [`lab4/`](lab4/).

| Challenge | Writeup | Code |
|---|---|---|
| assassination | [writeup](writeups/lab4/assassination.md) | [`lab4/assassination/`](lab4/assassination/) |
| fd | [writeup](writeups/lab4/fd.md) | [`lab4/fd/`](lab4/fd/) |
| gs-random | [writeup](writeups/lab4/gs-random.md) | [`lab4/gs-random/`](lab4/gs-random/) |
| mini-heartbleed | [writeup](writeups/lab4/mini-heartbleed.md) | [`lab4/mini-heartbleed/`](lab4/mini-heartbleed/) |
| pltgot | [writeup](writeups/lab4/pltgot.md) | [`lab4/pltgot/`](lab4/pltgot/) |
| ssp | [writeup](writeups/lab4/ssp.md) | [`lab4/ssp/`](lab4/ssp/) |
| stackshield | [writeup](writeups/lab4/stackshield.md) | [`lab4/stackshield/`](lab4/stackshield/) |
| terminator | [writeup](writeups/lab4/terminator.md) | [`lab4/terminator/`](lab4/terminator/) |
| tls | [writeup](writeups/lab4/tls.md) | [`lab4/tls/`](lab4/tls/) |
| weak-random | [writeup](writeups/lab4/weak-random.md) | [`lab4/weak-random/`](lab4/weak-random/) |

## Lab 5

Format strings & ASLR. Code is in [`lab5/`](lab5/).

| Challenge | Writeup | Code |
|---|---|---|
| brainfxxk | [writeup](writeups/lab5/brainfxxk.md) | [`lab5/brainfxxk/`](lab5/brainfxxk/) |
| fd-const | [writeup](writeups/lab5/fd-const.md) | [`lab5/fd-const/`](lab5/fd-const/) |
| fmtstr-digging | [writeup](writeups/lab5/fmtstr-digging.md) | [`lab5/fmtstr-digging/`](lab5/fmtstr-digging/) |
| fmtstr-heap | [writeup](writeups/lab5/fmtstr-heap.md) | [`lab5/fmtstr-heap/`](lab5/fmtstr-heap/) |
| fmtstr-read | [writeup](writeups/lab5/fmtstr-read.md) | [`lab5/fmtstr-read/`](lab5/fmtstr-read/) |
| fmtstr-write | [writeup](writeups/lab5/fmtstr-write.md) | [`lab5/fmtstr-write/`](lab5/fmtstr-write/) |
| libbase | [writeup](writeups/lab5/libbase.md) | [`lab5/libbase/`](lab5/libbase/) |
| mini-sudo | [writeup](writeups/lab5/mini-sudo.md) | [`lab5/mini-sudo/`](lab5/mini-sudo/) |
| moving-target | [writeup](writeups/lab5/moving-target.md) | [`lab5/moving-target/`](lab5/moving-target/) |
| profile | [writeup](writeups/lab5/profile.md) | [`lab5/profile/`](lab5/profile/) |

## Lab 6

Return-oriented programming. Code is in [`lab6/`](lab6/).

| Challenge | Writeup | Code |
|---|---|---|
| find-gadget | [writeup](writeups/lab6/find-gadget.md) | [`lab6/find-gadget/`](lab6/find-gadget/) |
| pop | [writeup](writeups/lab6/pop.md) | [`lab6/pop/`](lab6/pop/) |
| puzzle | [writeup](writeups/lab6/puzzle.md) | [`lab6/puzzle/`](lab6/puzzle/) |
| rop-64 | [writeup](writeups/lab6/rop-64.md) | [`lab6/rop-64/`](lab6/rop-64/) |
| upto-retaddr | [writeup](writeups/lab6/upto-retaddr.md) | [`lab6/upto-retaddr/`](lab6/upto-retaddr/) |

## Other

- [`cb25/`](cb25/) — separate CTF tasks (not part of the labs).
