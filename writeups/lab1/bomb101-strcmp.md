## Description

### preventing bomb explosion
So the first question I needed to answer is, what causes the bomb to explode, and how can I avoid triggering it while solving the challenge. 

First I dumped the assembly from `objdump -M intel -d ./bomb.` 

Then I dumped named symbols using `nm -n ./bomb`

I also dumped strings with addresses by using `strings -tx ./bomb`. 

With these three files, I was able to trace through the assembly code to see what it does overall. 

main calls set_apikey, then calls checkin which checks into the server. it also hooks SIGINT with a custom handler that prints a suspenseful message and then exit(16). 

For each phase, it basically seems to do the same thing: 
1. increments the cur_phase counter, 
2. calls read_line, which parses user input, outputting the string/pointer eax. read_line will explode the bomb if the user input exceeds 77 bytes. 
3. Then push eax onto stack, and call the phase_ function. 

So since the only way the server is contacted is via explode_bomb function, we can just set a breakpoint using `b explode_bomb` in GDB when testing the exploits. 

### phase_strcmp
Now, how do we solve this phase?
I got this output from disass command in gdb/pwndbg. 

```
phase_strcmp:
   0x08049caa <+0>:	push   ebp
   0x08049cab <+1>:	mov    ebp,esp
   0x08049cad <+3>:	sub    esp,0x18
   0x08049cb0 <+6>:	mov    DWORD PTR [ebp-0xc],0x804b91c    ; set the variable at [ebp-0xc] -> "What were the last four digits of your childhood telephone number?""
   0x08049cb7 <+13>:	sub    esp,0x8
   0x08049cba <+16>:	push   DWORD PTR [ebp-0xc]          ; i think this pushes the -> "What were the last four digits of your childhood telephone number?" onto the stack
   0x08049cbd <+19>:	push   DWORD PTR [ebp+0x8]      ; ?? pushes the argument that was pushed with (push eax) before calling phase_strcmp (user input from read_line)
   0x08049cc0 <+22>:	call   0x8049749 <strings_not_equal> ; comparing user input with the string above
   0x08049cc5 <+27>:	add    esp,0x10
   0x08049cc8 <+30>:	test   eax,eax ; if strings are equal, don't explode the bomb? zero flag will only be set if eax is 0
   0x08049cca <+32>:	je     0x8049cd1 <phase_strcmp+39> 
   0x08049ccc <+34>:	call   0x8049a92 <explode_bomb>
   0x08049cd1 <+39>:	sub    esp,0xc
   0x08049cd4 <+42>:	push   DWORD PTR [ebp+0x8]    ; push the argument again to print the key, i suppose it is maybe used by the key function some how 
   0x08049cd7 <+45>:	call   0x8049b89 <print_key> ; 
   0x08049cdc <+50>:	add    esp,0x10
   0x08049cdf <+53>:	nop
   0x08049ce0 <+54>:	leave
   0x08049ce1 <+55>:	ret
```


## Exploit
Since we compare [ebp+0x8] (the user input) with [ebp-0xc], which was set to 0x804b91c in line: <phase_strcmp+6>

If we look at the output of strings, we can see that there is a string that appears at offset 91c: 
```
"What were the last four digits of your childhood telephone number?\n" 
```


