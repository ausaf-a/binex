## Description
phase_funcall consists of two functions. 

the outer function, phase_funcall, pushes arguments onto the stack and calls func_game. 

```asm
phase_funcall:
...
   0x08049d4c <+6>:	    push   0x804b95f ; "scissors"
   0x08049d51 <+11>:	push   0x804b968 ; "paper"
   0x08049d56 <+16>:	push   0x804b96e ; "rock"
   0x08049d5b <+21>:	push   DWORD PTR [ebp+0x8] ; user input
   0x08049d5e <+24>:	call   0x8049ce2 <func_game>
```

then func_game shuffles rock paper scissors onto the stack, like an array, and also creates space for a local counter variable. 

I created a stack diagram and analyzed the logic in disassembled func_game code:  

```asm
; esp -> (top of stack @ ebp-0x18) -> "paper"
;         (ebp-0x14) -> "rock"
;         (ebp-0x10) -> "scissors"
;         (ebp-0xc)  -> 0x00000000



; ebp:        saved ebp value
; ebp+0x4:    return address (inside phase_funcall)
; ebp+0x8:    [ebp+0x8] (user input from before)
; ebp+0xc:    rock
; ebp+0x10:   paper
; ebp+0x14:   scissors

func_game:
   0x08049ce2 <+0>:	    push   ebp                      ; prologue
   0x08049ce3 <+1>:	    mov    ebp,esp
   0x08049ce5 <+3>:	    sub    esp,0x18
   0x08049ce8 <+6>:	    mov    eax,DWORD PTR [ebp+0x10] ; eax = paper 
   0x08049ceb <+9>:	    mov    DWORD PTR [ebp-0x18],eax ; store paper at top of stack 
   0x08049cee <+12>:	mov    eax,DWORD PTR [ebp+0xc]  ; eax = rock 
   0x08049cf1 <+15>:	mov    DWORD PTR [ebp-0x14],eax ; store rock under paper
   0x08049cf4 <+18>:	mov    eax,DWORD PTR [ebp+0x14] ; eax = scissors 
   0x08049cf7 <+21>:	mov    DWORD PTR [ebp-0x10],eax ; store scissors under rock
   0x08049cfa <+24>:	mov    DWORD PTR [ebp-0xc],0x0  ; store 0 under scissors (counter = 0) 
   0x08049d01 <+31>:	jmp    0x8049d21 <func_game+63> 
   0x08049d03 <+33>:	mov    eax,DWORD PTR [ebp-0xc]  ; loop_start: eax = counter
   0x08049d06 <+36>:	mov    eax,DWORD PTR [ebp+eax*4-0x18]   ; eax = esp[counter]
   0x08049d0a <+40>:	sub    esp,0x8          ; make space for 2 args 
   0x08049d0d <+43>:	push   DWORD PTR [ebp+0x8] ; push user input
   0x08049d10 <+46>:	push   eax           
   0x08049d11 <+47>:	call   0x8049749 <strings_not_equal>
   0x08049d16 <+52>:	add    esp,0x10
   0x08049d19 <+55>:	test   eax,eax
   0x08049d1b <+57>:	je     0x8049d29 <func_game+71>  ; if user input matches rock, paper, or scissors, break out of loop 
   0x08049d1d <+59>:	add    DWORD PTR [ebp-0xc],0x1
   0x08049d21 <+63>:	cmp    DWORD PTR [ebp-0xc],0x2 ; cmp the counter with 2
   0x08049d25 <+67>:	jle    0x8049d03 <func_game+33>; if counter <= 2, goto loop_start 
   0x08049d27 <+69>:	jmp    0x8049d2a <func_game+72>; else,z exit loop 
   0x08049d29 <+71>:	nop
   0x08049d2a <+72>:	cmp    DWORD PTR [ebp-0xc],0x2  ; cmp (counter, 2)
   0x08049d2e <+76>:	je     0x8049d35 <func_game+83> ; if counter != 2, explode bomb
   0x08049d30 <+78>:	call   0x8049a92 <explode_bomb> ; boom! 
   0x08049d35 <+83>:	sub    esp,0xc               ; not exploded, add more stack space    
   0x08049d38 <+86>:	push   DWORD PTR [ebp+0x8]  ; now push the user input 
   0x08049d3b <+89>:	call   0x8049b89 <print_key> ; print the key
   0x08049d40 <+94>:	add    esp,0x10
   0x08049d43 <+97>:	nop
   0x08049d44 <+98>:	leave
   0x08049d45 <+99>:	ret
```

I also traced the execution in gdb/pwndbg to validate my assumptions. 

so i hypothesize that logic inside func_game roughly equates to this C code: 
```c
   char*  arr[3]; 
   arr[0] = "paper"; 
   arr[1] = "rock";
   arr[2] = "scissors";
   int ct = 0;
   while ct <= 2: 
      curr_test = arr[ct]
      if strcmp(user_input, curr_test) == 0: 
          break
      ct+=1
   if ct != 2:
      explode_bomb()
   print_key(user_input)
```

meaning that the match must occur at index 2 to avoid printing the bomb. this is only possible if the user input is "scissors"

## Exploit

answer: 
```
scissors
```
