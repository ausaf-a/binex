set follow-fork-mode child
unset environment
break *main+0x30
run
print $ebp-0x110
x/20wx $ebp-0x110
continue
