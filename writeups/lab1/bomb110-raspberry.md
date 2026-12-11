## Description 
This one was easy compared to the secret phase. Just glancing at the function, I see it first computes pi to some precision. 
Then, it checks the length of the user input string to be 41 characters (0x29). 

Then, it loops through each character of the user input and compares it to the corresponding character in the computed pi string. If any character doesn't match, the bomb explodes.

So we just need to provide the first 41 characters of pi, which is:
3.141592653589793238462643383279502884197

```asm

phase_pi:
   0x0804a379 <+0>:	    push   ebp
   0x0804a37a <+1>:	    mov    ebp,esp
   0x0804a37c <+3>:	    sub    esp,0x418
   0x0804a382 <+9>:	    lea    eax,[ebp-0x40c]
   0x0804a388 <+15>:	add    eax,0x1
   0x0804a38b <+18>:	sub    esp,0x8
   0x0804a38e <+21>:	push   0x28
   0x0804a390 <+23>:	push   eax
   0x0804a391 <+24>:	call   0x804a256 <compute_pi>
   0x0804a396 <+29>:	add    esp,0x10
   0x0804a399 <+32>:	mov    BYTE PTR [ebp-0x40c],0x33
   0x0804a3a0 <+39>:	mov    BYTE PTR [ebp-0x40b],0x2e
   0x0804a3a7 <+46>:	sub    esp,0xc
   0x0804a3aa <+49>:	push   DWORD PTR [ebp+0x8]
   0x0804a3ad <+52>:	call   0x804971d <string_length>    ; get length of user input
   0x0804a3b2 <+57>:	add    esp,0x10
   0x0804a3b5 <+60>:	cmp    eax,0x29                     ; input length must be 41 
   0x0804a3b8 <+63>:	je     0x804a3bf <phase_pi+70>
   0x0804a3ba <+65>:	call   0x8049a92 <explode_bomb>
   0x0804a3bf <+70>:	mov    DWORD PTR [ebp-0xc],0x0   ; i = 0
   0x0804a3c6 <+77>:	jmp    0x804a3ee <phase_pi+117>
   0x0804a3c8 <+79>:	lea    edx,[ebp-0x40c]       ;   edx = &pi    
   0x0804a3ce <+85>:	mov    eax,DWORD PTR [ebp-0xc]
   0x0804a3d1 <+88>:	add    eax,edx
   0x0804a3d3 <+90>:	movzx  edx,BYTE PTR [eax]
   0x0804a3d6 <+93>:	mov    ecx,DWORD PTR [ebp-0xc]
   0x0804a3d9 <+96>:	mov    eax,DWORD PTR [ebp+0x8]
   0x0804a3dc <+99>:	add    eax,ecx
   0x0804a3de <+101>:	movzx  eax,BYTE PTR [eax]
   0x0804a3e1 <+104>:	cmp    dl,al
   0x0804a3e3 <+106>:	je     0x804a3ea <phase_pi+113>
   0x0804a3e5 <+108>:	call   0x8049a92 <explode_bomb>
   0x0804a3ea <+113>:	add    DWORD PTR [ebp-0xc],0x1
   0x0804a3ee <+117>:	cmp    DWORD PTR [ebp-0xc],0x28  ; i < 40
   0x0804a3f2 <+121>:	jle    0x804a3c8 <phase_pi+79>   ; loop
   0x0804a3f4 <+123>:	sub    esp,0xc
   0x0804a3f7 <+126>:	push   DWORD PTR [ebp+0x8]
   0x0804a3fa <+129>:	call   0x8049b89 <print_key>
   0x0804a3ff <+134>:	add    esp,0x10
   0x0804a402 <+137>:	nop
   0x0804a403 <+138>:	leave
   0x0804a404 <+139>:	ret
```

## Exploit 

```
3.141592653589793238462643383279502884197
```

