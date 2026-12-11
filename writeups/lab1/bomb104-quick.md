## Description
First I reversed the phase_quick function, here are my comments: 

```asm
phase_quick:
   0x08049d9d <+0>:	    push   ebp            
   0x08049d9e <+1>:	    mov    ebp,esp
   0x08049da0 <+3>:	    sub    esp,0x28     ; make 40 bytes of stack space
   0x08049da3 <+6>:	    sub    esp,0x8      ; align stack to 16 bytes
   0x08049da6 <+9>:	    lea    eax,[ebp-0x24] ; load address of local array into eax
   0x08049da9 <+12>:	push   eax                  ; push empty array to store numbers 
   0x08049daa <+13>:	push   DWORD PTR [ebp+0x8]  ; push the input string
   0x08049dad <+16>:	call   0x80496c9 <read_six_numbers> ; call read_six_numbers
   0x08049db2 <+21>:	add    esp,0x10                     ; clean up the stack after the call
   0x08049db5 <+24>:	mov    eax,DWORD PTR [ebp-0x24] 
   0x08049db8 <+27>:	test   eax,eax                      ; check if the first number is negative
   0x08049dba <+29>:	jns    0x8049dc1 <phase_quick+36>   ; if not negative, jump to continue
   0x08049dbc <+31>:	call   0x8049a92 <explode_bomb>     ; explode the bomb if negative
   0x08049dc1 <+36>:	mov    DWORD PTR [ebp-0xc],0x1      ; initialize loop counter i to 1
   0x08049dc8 <+43>:	jmp    0x8049ded <phase_quick+80>   ; jump to the loop condition check
   0x08049dca <+45>:	mov    eax,DWORD PTR [ebp-0xc]          ; loopbody: eax = i  
   0x08049dcd <+48>:	mov    edx,DWORD PTR [ebp+eax*4-0x24]   ; edx = array[i]
   0x08049dd1 <+52>:	mov    eax,DWORD PTR [ebp-0xc]          ; eax = i
   0x08049dd4 <+55>:	sub    eax,0x1                          ; eax = i - 1    
   0x08049dd7 <+58>:	mov    ecx,DWORD PTR [ebp+eax*4-0x24]   ; ecx = array[i - 1]
   0x08049ddb <+62>:	mov    eax,DWORD PTR [ebp-0xc]          ; eax = i    
   0x08049dde <+65>:	add    eax,ecx                          ; eax = i + array[i - 1]   
   0x08049de0 <+67>:	cmp    edx,eax                          ; compare array[i] with (i + array[i - 1])   
   0x08049de2 <+69>:	je     0x8049de9 <phase_quick+76>       ; if equal, continue to increment i 
   0x08049de4 <+71>:	call   0x8049a92 <explode_bomb>
   0x08049de9 <+76>:	add    DWORD PTR [ebp-0xc],0x1      ; i++
   0x08049ded <+80>:	cmp    DWORD PTR [ebp-0xc],0x5      ; compare i with 5
   0x08049df1 <+84>:	jle    0x8049dca <phase_quick+45>   ; if i <= 5, execute loop body 
   0x08049df3 <+86>:	sub    esp,0xc                      ; else print the key 
   0x08049df6 <+89>:	push   DWORD PTR [ebp+0x8]
   0x08049df9 <+92>:	call   0x8049b89 <print_key>
   0x08049dfe <+97>:	add    esp,0x10
   0x08049e01 <+100>:	nop
   0x08049e02 <+101>:	leave
   0x08049e03 <+102>:	ret
```

Okay. so in phase_quick, we parse 6 space-separated integers from the user input into an array. Then, we iterate over an array with a condition check. 

We can see there is a constraint array[i] = i + array[i-1], so the sequence must be strictly increasing, each time by 1 more than the previous. 

equivalent C code would be something like5

```c
   void phase_quick(char* user_input) {
      int array[6]; 
      read_six_numbers(&array, user_input);

      if (array[0] < 0) {
         explode_bomb(); 
      }

      for (int i=1; i<=5; i++) {
      if (array[i] != array[i-1] + i) {
         explode_bomb(); 
      }
   } 
   print_flag()
   }
```


## Exploit 

We can construct an array that satisfies the constraints, as we start at a non-negative value 0, then just add 1,2,3,4,5 respectively

```
0 1 3 6 10 15
```