
phase_array: 
   0x08049faa <+0>:	    push   ebp
   0x08049fab <+1>:	    mov    ebp,esp
   0x08049fad <+3>:	    sub    esp,0x28
   0x08049fb0 <+6>:	    lea    eax,[ebp-0x1c]
   0x08049fb3 <+9>:	    push   eax
   0x08049fb4 <+10>:	lea    eax,[ebp-0x18]
   0x08049fb7 <+13>:	push   eax
   0x08049fb8 <+14>:	push   0x804b97e
   0x08049fbd <+19>:	push   DWORD PTR [ebp+0x8]
   0x08049fc0 <+22>:	call   0x8049150 <__isoc99_sscanf@plt>
   0x08049fc5 <+27>:	add    esp,0x10
   0x08049fc8 <+30>:	mov    DWORD PTR [ebp-0x14],eax
   0x08049fcb <+33>:	cmp    DWORD PTR [ebp-0x14],0x1
   0x08049fcf <+37>:	jg     0x8049fd6 <phase_array+44> ; if more than 1 number entered 
   0x08049fd1 <+39>:	call   0x8049a92 <explode_bomb>
   0x08049fd6 <+44>:	mov    eax,DWORD PTR [ebp-0x18]   ; 
   0x08049fd9 <+47>:	and    eax,0xf
   0x08049fdc <+50>:	mov    DWORD PTR [ebp-0x18],eax    ; num1 &= 15
   0x08049fdf <+53>:	mov    DWORD PTR [ebp-0xc],0x0     ;  a = 0
   0x08049fe6 <+60>:	mov    DWORD PTR [ebp-0x10],0x0     ; b = 0
   0x08049fed <+67>:	jmp    0x804a006 <phase_array+92>   ; goto BLOCK
   0x08049fef <+69>:	add    DWORD PTR [ebp-0xc],0x1      ; ARR a+=1
   0x08049ff3 <+73>:	mov    eax,DWORD PTR [ebp-0x18]     ; 
   0x08049ff6 <+76>:	mov    eax,DWORD PTR [eax*4+0x804e5a0] ; array@0x804e510 eax=array[num1]
   0x08049ffd <+83>:	mov    DWORD PTR [ebp-0x18],eax     ; num1 = array[num1]
   0x0804a000 <+86>:	mov    eax,DWORD PTR [ebp-0x18]     
   0x0804a003 <+89>:	add    DWORD PTR [ebp-0x10],eax     ; b += num1
   0x0804a006 <+92>:	mov    eax,DWORD PTR [ebp-0x18]     ; access num1
   0x0804a009 <+95>:	cmp    eax,0xf              
   0x0804a00c <+98>:	jne    0x8049fef <phase_array+69>   ; BLOCK if num1!=15 goto ARR
   0x0804a00e <+100>:	cmp    DWORD PTR [ebp-0xc],0xf      ; 
   0x0804a012 <+104>:	jne    0x804a01c <phase_array+114>  ; if a != 15 explode bomb
   0x0804a014 <+106>:	mov    eax,DWORD PTR [ebp-0x1c]     ;  eax = num2
   0x0804a017 <+109>:	cmp    DWORD PTR [ebp-0x10],eax     ;  
   0x0804a01a <+112>:	je     0x804a021 <phase_array+119>  ; if num2 != b explode bomb
   0x0804a01c <+114>:	call   0x8049a92 <explode_bomb>     
   0x0804a021 <+119>:	sub    esp,0xc                  
   0x0804a024 <+122>:	push   DWORD PTR [ebp+0x8]
   0x0804a027 <+125>:	call   0x8049b89 <print_key>
   0x0804a02c <+130>:	add    esp,0x10
   0x0804a02f <+133>:	nop
   0x0804a030 <+134>:	leave
   0x0804a031 <+135>:	ret


```
