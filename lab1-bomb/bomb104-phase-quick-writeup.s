read_six_numbers:
   0x080496c9 <+0>:	    push   ebp
   0x080496ca <+1>:	    mov    ebp,esp
   0x080496cc <+3>:	    push   esi
   0x080496cd <+4>:	    push   ebx
   0x080496ce <+5>:	    sub    esp,0x10
   0x080496d1 <+8>:	    mov    eax,DWORD PTR [ebp+0xc]
   0x080496d4 <+11>:	lea    esi,[eax+0x14]
   0x080496d7 <+14>:	mov    eax,DWORD PTR [ebp+0xc]
   0x080496da <+17>:	lea    ebx,[eax+0x10]
   0x080496dd <+20>:	mov    eax,DWORD PTR [ebp+0xc]
   0x080496e0 <+23>:	lea    ecx,[eax+0xc]
   0x080496e3 <+26>:	mov    eax,DWORD PTR [ebp+0xc]
   0x080496e6 <+29>:	lea    edx,[eax+0x8]
   0x080496e9 <+32>:	mov    eax,DWORD PTR [ebp+0xc]
   0x080496ec <+35>:	add    eax,0x4
   0x080496ef <+38>:	push   esi
   0x080496f0 <+39>:	push   ebx
   0x080496f1 <+40>:	push   ecx
   0x080496f2 <+41>:	push   edx
   0x080496f3 <+42>:	push   eax
   0x080496f4 <+43>:	push   DWORD PTR [ebp+0xc]
   0x080496f7 <+46>:	push   0x804b498
   0x080496fc <+51>:	push   DWORD PTR [ebp+0x8]
   0x080496ff <+54>:	call   0x8049150 <__isoc99_sscanf@plt>
   0x08049704 <+59>:	add    esp,0x20
   0x08049707 <+62>:	mov    DWORD PTR [ebp-0xc],eax
   0x0804970a <+65>:	cmp    DWORD PTR [ebp-0xc],0x5
   0x0804970e <+69>:	jg     0x8049715 <read_six_numbers+76>
   0x08049710 <+71>:	call   0x8049a92 <explode_bomb>
   0x08049715 <+76>:	nop
   0x08049716 <+77>:	lea    esp,[ebp-0x8]
   0x08049719 <+80>:	pop    ebx
   0x0804971a <+81>:	pop    esi
   0x0804971b <+82>:	pop    ebp
   0x0804971c <+83>:	ret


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

