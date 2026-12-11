## Description 

While figuring this out, I ended up creating a gdb script to ignore checking the API key with the server, and ignore calls to explode_bomb. 

Ghidra was showing me a seemingly corrupted function since there is an int3 instruction in the middle of the code, so, I just had to rely on the assembly.
It seems like the actual program itself would handle the TRAP if there's no debugger. but if there is a debugger, then the debugger gets the TRAP so the signal handler doesn't execute. 

So if there is no debugger, then the sigtrap_handler that it registers at the beginning of this phase would execute. 


### phase_signal overview: 
1. register a handler for SIGTRAP
2. copy the first 50 chars from user input into a stack buffer
3. iterate over the stack buffer and apply a caesar cipher 
4. check the first 20 characters to ensure that it matches a string

### ANti debugging with SIGTRAP + sigtrap_handler

It is registered `signal(SIGTRAP, 0x401c60 <sigtrap_handler>)`
so let's look at the handler there: 

```c
//`printf "TrapCounter: %d\n", *0x40a560`

sigtrap_handler: 
   0x401c60:	endbr64
   0x401c64:	sub    rsp,0x8
   0x401c68:	mov    edx,DWORD PTR [rip+0x88f2]        # 0x40a560
   0x401c6e:	test   edx,edx                           // edx = CT, 
   0x401c70:	jne    0x401cb0                         // jump to RPRINT if CT !=0
   0x401c72:	add    edx,0x2                          // INC_CT:  
   0x401c75:	mov    esi,0x403107                     // "# %02d%%"
   0x401c7a:	mov    edi,0x2                          // STDOUT
   0x401c7f:	xor    eax,eax
   0x401c81:	mov    DWORD PTR [rip+0x88d9],edx        # 0x40a560  // update CT = CT + 2
   0x401c87:	call   0x401370 <__printf_chk@plt>      // printf_chk(2, "# %02d%%", CT) first 2 digits of CT with a leading 0. 
   0x401c8c:	mov    rdi,QWORD PTR [rip+0x346d]        # 0x405100 <stdout>
   0x401c93:	call   0x401340 <fflush@plt>            // fflush(stdout)
   0x401c98:	mov    edi,0x186a0                      // arg1 = 100000 (0.1 seconds)
   0x401c9d:	add    rsp,0x8
   0x401ca1:	jmp    0x4013e0 <usleep@plt>            // jump to 0x413e0 WILLSLEEP
   0x401ca6:	cs nop WORD PTR [rax+rax*1+0x0]
   0x401cb0:	mov    esi,0x403102                    // RPRINT
   0x401cb5:	mov    edi,0x2
   0x401cba:	xor    eax,eax
   0x401cbc:	call   0x401370 <__printf_chk@plt>      // printf_chk(2, "\b\b\b\b")
   0x401cc1:	mov    edx,DWORD PTR [rip+0x8899]        # 0x40a560
   0x401cc7:	jmp    0x401c72                         // jump to INC_COUNTER  
   0x401cc9:	nop    DWORD PTR [rax+0x0]
   0x401cd0:	endbr64
   0x401cd4:	push   rbp
   0x401cd5:	mov    esi,0x22
   0x401cda:	push   rbx
   0x401cdb:	mov    rbx,rdi
   0x401cde:	sub    rsp,0xc18
   0x401ce5:	mov    rax,QWORD PTR fs:0x28
   0x401cee:	mov    QWORD PTR [rsp+0xc08],rax
   0x401cf6:	xor    eax,eax
   0x401cf8:	call   0x401290 <strchr@plt>
   0x401cfd:	test   rax,rax
   0x401d00:	jne    0x401401
   0x401d06:	mov    esi,0x27
   0x401d0b:	mov    rdi,rbx
   0x401d0e:	call   0x401290 <strchr@plt>
   0x401d13:	test   rax,rax


WILLSLEEP:
   0x4013e0 <usleep@plt>:	endbr64
   0x4013e4 <usleep@plt+4>:	jmp    QWORD PTR [rip+0x3cfe]   // 0x4050e8 <usleep@got.plt> sleep for 0.1s
```

so if the program receives a SIGTRAP which causes its handler to fire, then it will increment 
the global @ [0x40a560] by 2.  

Later, when rip is `0x402045` there is logic that explodes the bomb if the global @ [0x40a560] != 100. So the program needs to receive 50 SIGTRAPs somehow.  

```
if(CT != 0) {
    move print cursor back 4 units. 
}
ct+=2
printf the percentage
fflush (stdout)
rdi=100000
jmp a few times until usleep is reached. usleep(100000) sleeps for 0.1 seconds. 
when usleep returns, it will redirect execution to whatever was happening before the sigtrap was received. 
```


### caesar cipher
Okay, so after that, it applies a caesar cipher to the input. 

```
   0x401ffb:	lea    rdi,[rsp+0x32]
   0x402000:	movsx  edx,BYTE PTR [rcx]
   0x402003:	sub    edx,0x1b
   0x402006:	movsxd rax,edx
   0x402009:	mov    esi,edx
   0x40200b:	imul   rax,rax,0xffffffffb40b40b5
   0x402012:	sar    esi,0x1f
   0x402015:	shr    rax,0x20
   0x402019:	add    eax,edx
   0x40201b:	sar    eax,0x6
   0x40201e:	sub    eax,esi
   0x402020:	imul   eax,eax,0x5b
   0x402023:	sub    edx,eax
   0x402025:	add    edx,0x20
   0x402028:	mov    BYTE PTR [rcx],dl
   0x40202a:	int3
   0x40202b:	add    rcx,0x1
   0x40202f:	cmp    rdi,rcx
   0x402032:	jne    0x402000
```
rcx is the pointer inside our buffer, and rdi is a pointer to the end of the buffer. 

```c
while (ptr != end) {
    *ptr = (char)(*ptr + -27) + (char)((*ptr + -27) / 91) * -91 + ' ';
    ptr+=1; 
}
```

I got the above from the decompiler. After some struggle, and chatgpt, I recognize that this is subtracting 27 from the char value, then modulus by 91. So there are 91 characters in the alphabet, and the base character is the space ' ' (32). 


#### checking against ciphered key
after applying the caesar, it checks some conditions on the first 21 characters the user enters: 

```c
   0x402067:	movabs rdx,0x78796a7068394f25
   0x402071:	mov    BYTE PTR [rsp+rax*1],0x0 
   0x402075:	xor    rdx,QWORD PTR [rsp+0x8]  // buf 8-15
   0x40207a:	movabs rax,0x3173742524247a47
   0x402084:	xor    rax,QWORD PTR [rsp]      // buf 0-7
   0x402088:	or     rax,rdx
   0x40208b:	je     0x4020b1 ----------------|
   0x40208d:	call   0x401a80 // explode      |
                                                |               
                                                |
   0x4020b1:	movabs rax,0x2626262678796a    <]   
   0x4020bb:	cmp    QWORD PTR [rsp+0xd],rax  // buf[13:21]
   0x4020c0:	jne    0x40208d  // explode
   0x4020c2:	jmp    0x402092  // print_key
```

1. buf[0:7] == 0x3173742524247a47
2. buf[8:15] == 0x78796a7068394f25
3. buf[13:21] == 0x2626262678796a
We can write a python function to quickly unpack a quad word into 8 characters

```python 
def x(h):
    msg = ''
    while h > 0:
        msg = chr(h & 255)
        h = h >> 8
    return msg 


>>> x(0x3173742524247a47) # 0 - 7
'Gz$$%ts1'
>>> x(0x78796a7068394f25) # 8 - 15
'%O9hpjyx'
>>> x(0x2626262678796a) # 13-20
'jyx&&&&'
```

to prevent bomb, after the caesar shift, the first 20 characters must match `Gz$$%ts1%O9hpjyx&&&&` 


From what we saw earlier, the caesar cipher's alphabet is characters 
with ascii code in the range [32, 122]. We define a function to decode this: 


```python

def caesar(src, shift, alphabet=alphabet):
    alphabet = " !" + '"' + "#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz"

    shifted = ''
    n = len(alphabet)
    start = ord(' ')
    for c in src:
        x = (ord(c) - start + shift) % n
        shifted += chr(x + start)
    return shifted

ciphertext = "Gz$$%ts1%O9hpjyx&&&&"
print(caesar(ciphertext, -5))   # decrypt
```

For some reason, shifting +27 didn't work. 
I got `Buzz on, J4ckets!!!!` only when I shift the ciphertext by -5.

But trying this in the debugger worked. The INT3 was really annoying to deal with while debugging, I think patching the binary would've been a better idea. 

## Exploit 

```
Buzz on, J4ckets!!!!
```