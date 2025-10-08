set follow-fork-mode child
unset environment
break main
run
info registers
x/10wx $esp
bt
continue
