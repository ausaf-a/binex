set follow-fork-mode child
set environment SHELLCODE=AAAAAAAAAAAABBBBBBBBBBBBCCCCCCCCCCCC
break main
run
x/200s $esp+0x200
quit
