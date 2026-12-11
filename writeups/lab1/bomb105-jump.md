## Description

```asm 

phase_jump:
   0x08049e04 <+0>:	    push   ebp
   0x08049e05 <+1>:	    mov    ebp,esp
   0x08049e07 <+3>:	    sub    esp,0x18                 ; allocate 24 bytes on stack (enough for 6 32-bit values)   
   0x08049e0a <+6>:	    mov    DWORD PTR [ebp-0xc],0x0  ; initialize local12=0
   0x08049e11 <+13>:	mov    DWORD PTR [ebp-0x10],0x0 ; local16=0
   0x08049e18 <+20>:	lea    eax,[ebp-0x18]           ; 
   0x08049e1b <+23>:	push   eax                      ; push &local24
   0x08049e1c <+24>:	lea    eax,[ebp-0x14]           ;
   0x08049e1f <+27>:	push   eax                      ; push &local20   
   0x08049e20 <+28>:	push   0x804b97e                ; push ptr to "%d %d"
   0x08049e25 <+33>:	push   DWORD PTR [ebp+0x8]      ; push input string
   0x08049e28 <+36>:	call   0x8049150 <__isoc99_sscanf@plt> ; sscanf(input, "%d %d", &local20, &local24)
   0x08049e2d <+41>:	add    esp,0x10
   0x08049e30 <+44>:	mov    DWORD PTR [ebp-0x10],eax     ; local16 = return value of sscanf ( number of successful assignments )
   0x08049e33 <+47>:	cmp    DWORD PTR [ebp-0x10],0x1     ; cmp local16 with 1
   0x08049e37 <+51>:	jg     0x8049e3e <phase_jump+58>    ; if local16 > 1 jump to +58
   0x08049e39 <+53>:	call   0x8049a92 <explode_bomb>     
   0x08049e3e <+58>:	mov    eax,DWORD PTR [ebp-0x14]     ; eax = local20
   0x08049e41 <+61>:	cmp    eax,0x7                      ; cmp eax with 7   
   0x08049e44 <+64>:	ja     0x8049e97 <phase_jump+147>   ; if the first number > 7 explode the bomb
   0x08049e46 <+66>:	mov    eax,DWORD PTR [eax*4+0x804b984]  ; first number is an index used to get a value 
   0x08049e4d <+73>:	jmp    eax                           ; jump to that value 
   0x08049e4f <+75>:	mov    DWORD PTR [ebp-0xc],0x25b    ; local12 = 603
   0x08049e56 <+82>:	jmp    0x8049e9c <phase_jump+152>   ; break;
   0x08049e58 <+84>:	mov    DWORD PTR [ebp-0xc],0x232    ; local12 = 562
   0x08049e5f <+91>:	jmp    0x8049e9c <phase_jump+152>   ; break;
   0x08049e61 <+93>:	mov    DWORD PTR [ebp-0xc],0x282    ; local12 = 642
   0x08049e68 <+100>:	jmp    0x8049e9c <phase_jump+152>   ; break;
   0x08049e6a <+102>:	mov    DWORD PTR [ebp-0xc],0x16c    ; local12 = 364
   0x08049e71 <+109>:	jmp    0x8049e9c <phase_jump+152>   ; break;
   0x08049e73 <+111>:	mov    DWORD PTR [ebp-0xc],0x2af    ; local12 = 687
   0x08049e7a <+118>:	jmp    0x8049e9c <phase_jump+152>   ; break;
   0x08049e7c <+120>:	mov    DWORD PTR [ebp-0xc],0x2c8    ; local12 = 712
   0x08049e83 <+127>:	jmp    0x8049e9c <phase_jump+152>   ; break;
   0x08049e85 <+129>:	mov    DWORD PTR [ebp-0xc],0x146    ; local12 = 326
   0x08049e8c <+136>:	jmp    0x8049e9c <phase_jump+152>   ; break;
   0x08049e8e <+138>:	mov    DWORD PTR [ebp-0xc],0x327    ; local12 = 807
   0x08049e95 <+145>:	jmp    0x8049e9c <phase_jump+152>   ; break;
   0x08049e97 <+147>:	call   0x8049a92 <explode_bomb>     ; explode the bomb
   0x08049e9c <+152>:	mov    eax,DWORD PTR [ebp-0x18]     
   0x08049e9f <+155>:	cmp    DWORD PTR [ebp-0xc],eax      ; compare local12 with the second number
   0x08049ea2 <+158>:	je     0x8049ea9 <phase_jump+165>   ; if they are equal continue else explode the bomb
   0x08049ea4 <+160>:	call   0x8049a92 <explode_bomb>
   0x08049ea9 <+165>:	sub    esp,0xc
   0x08049eac <+168>:	push   DWORD PTR [ebp+0x8]
   0x08049eaf <+171>:	call   0x8049b89 <print_key>
   0x08049eb4 <+176>:	add    esp,0x10
   0x08049eb7 <+179>:	nop
   0x08049eb8 <+180>:	leave
   0x08049eb9 <+181>:	ret
```

Okay, we input two numbers a and b. 

a must be <= 7, otherwise the bomb explodes. also, we use it to index into a table located at 0x804b984, 
which is used to jump to an instruction. 

I used gdb/pwndbg to read the values in this table like so:  
```asm
pwndbg> x/8wx 0x804b984
0x804b984:	0x08049e4f	0x08049e58	0x08049e61	0x08049e6a
0x804b994:	0x08049e73	0x08049e7c	0x08049e85	0x08049e8e
pwndbg> x/i 0x08049e4f
   0x8049e4f <phase_jump+75>:	mov    DWORD PTR [ebp-0xc],0x25b // 0 -> 603
pwndbg> x/i 0x08049e58
   0x8049e58 <phase_jump+84>:	mov    DWORD PTR [ebp-0xc],0x232 // 1 -> 562
pwndbg> x/i 0x08049e61
   0x8049e61 <phase_jump+93>:	mov    DWORD PTR [ebp-0xc],0x282 // 2 -> 642
pwndbg> x/i 0x08049e6a
   0x8049e6a <phase_jump+102>:	mov    DWORD PTR [ebp-0xc],0x16c // 3 -> 364
pwndbg> x/i 0x08049e73
   0x8049e73 <phase_jump+111>:	mov    DWORD PTR [ebp-0xc],0x2af // 4 -> 687
pwndbg> x/i 0x08049e7c
   0x8049e7c <phase_jump+120>:	mov    DWORD PTR [ebp-0xc],0x2c8 // 5 -> 712 
pwndbg> x/i 0x08049e85
   0x8049e85 <phase_jump+129>:	mov    DWORD PTR [ebp-0xc],0x146 // 6 -> 326
pwndbg> x/i 0x08049e8e
   0x8049e8e <phase_jump+138>:	mov    DWORD PTR [ebp-0xc],0x327 // 7 -> 807
```

equivalent c code for sanity: 
```c
void phase_jump(char* user_input) {
    int result=0; 
    int target=0; 
    int a; 
    int b; 

    result = sscanf(user_input, "%d %d", &a, &b); 
    if (result <= 1) {
        explode_bomb(); 
    }

    if (a > 7) {
        explode_bomb(); 
    }

    // there is a table of addresses located at 0x804b984
    // based on the value of a, we jump to a location which sets the target value 
    // i think this translates to a switch statement

    switch (a) {
        case 0: 
            target = 603;
            break; 
        case 1: 
            target = 562;
            break; 
        case 2: 
            target = 642;
            break; 
        case 3: 
            target = 364;
            break; 
        case 4: 
            target = 687;
            break; 
        case 5: 
            target = 712;
            break; 
        case 6: 
            target = 326;
            break; 
        case 7: 
            target = 807;
            break; 
    }

    if (b != target) {
        explode_bomb(); 
    }

    print_key(user_input); 
}

```

## Exploit 

So, we just need to make sure we pick the right pair of numbers based on the jump table. For simplicity, we can pick the first entry in the table: 
```
0 603
```