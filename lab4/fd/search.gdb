
set follow-fork-mode child
file ./target
set args $(cat sc.bin)
break main
run
x/100s 0xff8e1000+0x1000
x/100s 0xff8e1000+0x2000
x/100s 0xff8e1000+0x3000
quit
