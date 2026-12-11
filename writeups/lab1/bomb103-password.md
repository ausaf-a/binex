# Description

```asm
phase_password:
   0x08049d69 <+0>:	    push   ebp
   0x08049d6a <+1>:	    mov    ebp,esp
   0x08049d6c <+3>:	    sub    esp,0x8
   0x08049d6f <+6>:	    mov    eax,ds:0x804e4a0                 ; eax = 1pAs$wOrd!
   0x08049d74 <+11>:	sub    esp,0x8
   0x08049d77 <+14>:	push   eax
   0x08049d78 <+15>:	push   DWORD PTR [ebp+0x8]
   0x08049d7b <+18>:	call   0x80497b4 <strings_equal>        ; strings_equal("1pAs$wOrd!", user_input)
   0x08049d80 <+23>:	add    esp,0x10
   0x08049d83 <+26>:	test   eax,eax
   0x08049d85 <+28>:	jne    0x8049d8c <phase_password+35>    ; avoid bomb if eax != 0. 
   0x08049d87 <+30>:	call   0x8049a92 <explode_bomb>
   0x08049d8c <+35>:	sub    esp,0xc
   0x08049d8f <+38>:	push   DWORD PTR [ebp+0x8]          
   0x08049d92 <+41>:	call   0x8049b89 <print_key>
   0x08049d97 <+46>:	add    esp,0x10
   0x08049d9a <+49>:	nop
   0x08049d9b <+50>:	leave
   0x08049d9c <+51>:	ret
```

Working backwards on this one, we see that to avoid exploding the bomb, we have to make sure strings_equal returns a nonzero value. 




I wanted to assume that strings_equal just checked that the strings were equal and returned 1 if they were. But the suspicious thing about this is instead of using the strings_not_equal function like the previous phases, it uses a different function called string_equal. So, looking at the disassembly, we can see that it has a misleading name: 

```asm
strings_equal:
   0x080497b4 <+0>:	push   ebp
   0x080497b5 <+1>:	mov    ebp,esp
   0x080497b7 <+3>:	push   ebx
   0x080497b8 <+4>:	sub    esp,0x10
   0x080497bb <+7>:	push   DWORD PTR [ebp+0x8]
   0x080497be <+10>:	call   0x804971d <string_length>
   0x080497c3 <+15>:	add    esp,0x4
   0x080497c6 <+18>:	mov    ebx,eax                  ; ebx = strlen(user_input)
   0x080497c8 <+20>:	push   DWORD PTR [ebp+0xc]
   0x080497cb <+23>:	call   0x804971d <string_length>   ; eax = strlen(password)
   0x080497d0 <+28>:	add    esp,0x4
   0x080497d3 <+31>:	cmp    ebx,eax                     
   0x080497d5 <+33>:	jne    0x80497de <strings_equal+42> 
   0x080497d7 <+35>:	mov    eax,0x0                          ; eax = 0
   0x080497dc <+40>:	jmp    0x804981a <strings_equal+102>    ; return 0 
   0x080497de <+42>:	mov    eax,DWORD PTR [ebp+0x8]          ; eax = user input (char *)
   0x080497e1 <+45>:	mov    DWORD PTR [ebp-0x8],eax          ; copy to stack at [ebp-0x8]
   0x080497e4 <+48>:	mov    eax,DWORD PTR [ebp+0xc]          ;  eax = password (char *)
   0x080497e7 <+51>:	mov    DWORD PTR [ebp-0xc],eax          ; copy to stack at [ebp-0xc]
   0x080497ea <+54>:	jmp    0x804980b <strings_equal+87>     ; check if pointer is at end of string 
   0x080497ec <+56>:	mov    eax,DWORD PTR [ebp-0x8]          ; eax = user_input pointer
   0x080497ef <+59>:	movzx  edx,BYTE PTR [eax]               ; edx = *user_input (character at this pointer)
   0x080497f2 <+62>:	mov    eax,DWORD PTR [ebp-0xc]          ; eax = password pointer
   0x080497f5 <+65>:	movzx  eax,BYTE PTR [eax]               ; eax = *password (character at this pointer)
   0x080497f8 <+68>:	cmp    dl,al                            ; cmp the two characters
   0x080497fa <+70>:	je     0x8049803 <strings_equal+79>     ; if they are equal, continue to increment both
   0x080497fc <+72>:	mov    eax,0x1                          
   0x08049801 <+77>:	jmp    0x804981a <strings_equal+102>    ; else, return 1 
   0x08049803 <+79>:	add    DWORD PTR [ebp-0x8],0x1  ; increment user_input pointer to next char
   0x08049807 <+83>:	add    DWORD PTR [ebp-0xc],0x1 ; increment password pointer to next char 
   0x0804980b <+87>:	mov    eax,DWORD PTR [ebp-0x8]  ; eax = user_input pointer
   0x0804980e <+90>:	movzx  eax,BYTE PTR [eax]       ; eax = *user_input (character at this poitner) 
   0x08049811 <+93>:	test   al,al                    ; is the character 0? 
   0x08049813 <+95>:	jne    0x80497ec <strings_equal+56> ; if it's not zero, continue loop 
   0x08049815 <+97>:	mov    eax,0x1
   0x0804981a <+102>:	mov    ebx,DWORD PTR [ebp-0x4]
   0x0804981d <+105>:	leave
   0x0804981e <+106>:	ret
```

Actually, if the input strings to this function are the same length, it immediately returns 0. 

Then, it will continue to compare character by character. If it finds a mismatch or reaches the end of the user input, it will return 

Since we need to return 1, we can pass any string that isn't equal to the password "1pAs$wOrd!" given it also doesn't trigger the explode_bomb from read_line by being too long. So we can just put something random

# Exploit 
I just chose to put AAA 
```
AAAA
```