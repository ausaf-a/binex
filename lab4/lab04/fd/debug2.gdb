set follow-fork-mode child
unset environment
break *0x0804cd3c
run
info registers
x/10wx $esp
x/10wx $esi
disas $eip-10,$eip+10
continue
