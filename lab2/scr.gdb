break *0x401a80 
command 
printf "[!] Tried exploding, returning early\n"
return
end

break *0x402302 
command
printf "[!] Intercepted server command: %s\n", $rsp+0x10
return
end

b *0x00401fa0
command
printf "[!] phase signal"
end 

b *0x401c60
command
printf "[+] inside sigtrap_handler.\nTrapCounter: %d\n", *0x40a560 
end

b *0x00402045
command
printf "[+] CHECK TRAPCOUNT.\nTrapCounter: %d\n", *0x40a560 
printf "[+] >:) MODIFY TRAPCOUNT.\nTrapCounter: %d\n", *0x40a560 
end 

b *0x00402088

b *0x004020b1

b *0x402196