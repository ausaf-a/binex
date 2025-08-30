; bomb101-phase-strcmp.s
; This file contains the disassembly of the phase_strcmp function from the bomb101 binary.

strings_not_equal:
   0x08049749 <+0>:	push   ebp
   0x0804974a <+1>:	mov    ebp,esp
   0x0804974c <+3>:	push   ebx
   0x0804974d <+4>:	sub    esp,0x10
   0x08049750 <+7>:	push   DWORD PTR [ebp+0x8]
   0x08049753 <+10>:	call   0x804971d <string_length>
   0x08049758 <+15>:	add    esp,0x4
   0x0804975b <+18>:	mov    ebx,eax
   0x0804975d <+20>:	push   DWORD PTR [ebp+0xc]
   0x08049760 <+23>:	call   0x804971d <string_length>
   0x08049765 <+28>:	add    esp,0x4
   0x08049768 <+31>:	cmp    ebx,eax
   0x0804976a <+33>:	je     0x8049773 <strings_not_equal+42>
   0x0804976c <+35>:	mov    eax,0x1
   0x08049771 <+40>:	jmp    0x80497af <strings_not_equal+102>
   0x08049773 <+42>:	mov    eax,DWORD PTR [ebp+0x8]
   0x08049776 <+45>:	mov    DWORD PTR [ebp-0x8],eax
   0x08049779 <+48>:	mov    eax,DWORD PTR [ebp+0xc]
   0x0804977c <+51>:	mov    DWORD PTR [ebp-0xc],eax
   0x0804977f <+54>:	jmp    0x80497a0 <strings_not_equal+87>
   0x08049781 <+56>:	mov    eax,DWORD PTR [ebp-0x8]
   0x08049784 <+59>:	movzx  edx,BYTE PTR [eax]
   0x08049787 <+62>:	mov    eax,DWORD PTR [ebp-0xc]
   0x0804978a <+65>:	movzx  eax,BYTE PTR [eax]
   0x0804978d <+68>:	cmp    dl,al
   0x0804978f <+70>:	je     0x8049798 <strings_not_equal+79>
   0x08049791 <+72>:	mov    eax,0x1
   0x08049796 <+77>:	jmp    0x80497af <strings_not_equal+102>
   0x08049798 <+79>:	add    DWORD PTR [ebp-0x8],0x1
   0x0804979c <+83>:	add    DWORD PTR [ebp-0xc],0x1
   0x080497a0 <+87>:	mov    eax,DWORD PTR [ebp-0x8]
   0x080497a3 <+90>:	movzx  eax,BYTE PTR [eax]
   0x080497a6 <+93>:	test   al,al
   0x080497a8 <+95>:	jne    0x8049781 <strings_not_equal+56>
   0x080497aa <+97>:	mov    eax,0x0
   0x080497af <+102>:	mov    ebx,DWORD PTR [ebp-0x4]
   0x080497b2 <+105>:	leave
   0x080497b3 <+106>:	ret


phase_strcmp:
   0x08049caa <+0>:	push   ebp
   0x08049cab <+1>:	mov    ebp,esp
   0x08049cad <+3>:	sub    esp,0x18
   0x08049cb0 <+6>:	mov    DWORD PTR [ebp-0xc],0x804b91c    ; variable at [ebp-0xc] -> "What were the last four digits of your childhood telephone number?""
   0x08049cb7 <+13>:	sub    esp,0x8
   0x08049cba <+16>:	push   DWORD PTR [ebp-0xc]          ; i think this pushes the "What were the last four digits of your childhood telephone number?" string onto the stack
   0x08049cbd <+19>:	push   DWORD PTR [ebp+0x8]      ; ?? pushes the argument that was pushed with (push eax) before calling phase_strcmp 
   0x08049cc0 <+22>:	call   0x8049749 <strings_not_equal> ; strings not equal()
   0x08049cc5 <+27>:	add    esp,0x10
   0x08049cc8 <+30>:	test   eax,eax ; if strings are equal, don't explode the bomb? zero flag will only be set if eax is 0
   0x08049cca <+32>:	je     0x8049cd1 <phase_strcmp+39> 
   0x08049ccc <+34>:	call   0x8049a92 <explode_bomb>
   0x08049cd1 <+39>:	sub    esp,0xc
   0x08049cd4 <+42>:	push   DWORD PTR [ebp+0x8]    ; push the argument again to print the key
   0x08049cd7 <+45>:	call   0x8049b89 <print_key> ; 
   0x08049cdc <+50>:	add    esp,0x10
   0x08049cdf <+53>:	nop
   0x08049ce0 <+54>:	leave
   0x08049ce1 <+55>:	ret




print_key:
   0x08049b89 <+0>:	push   ebp
   0x08049b8a <+1>:	mov    ebp,esp
   0x08049b8c <+3>:	sub    esp,0xc18
   0x08049b92 <+9>:	sub    esp,0x8
   0x08049b95 <+12>:	push   0x22
   0x08049b97 <+14>:	push   DWORD PTR [ebp+0x8]
   0x08049b9a <+17>:	call   0x8049130 <strchr@plt>
   0x08049b9f <+22>:	add    esp,0x10
   0x08049ba2 <+25>:	test   eax,eax
   0x08049ba4 <+27>:	jne    0x8049bba <print_key+49>
   0x08049ba6 <+29>:	sub    esp,0x8
   0x08049ba9 <+32>:	push   0x27
   0x08049bab <+34>:	push   DWORD PTR [ebp+0x8]
   0x08049bae <+37>:	call   0x8049130 <strchr@plt>
   0x08049bb3 <+42>:	add    esp,0x10
   0x08049bb6 <+45>:	test   eax,eax
   0x08049bb8 <+47>:	je     0x8049bc9 <print_key+64>
   0x08049bba <+49>:	sub    esp,0x8
   0x08049bbd <+52>:	push   0x804b88c
   0x08049bc2 <+57>:	push   0x1
   0x08049bc4 <+59>:	call   0x80490a0 <err@plt>
   0x08049bc9 <+64>:	sub    esp,0xc
   0x08049bcc <+67>:	push   DWORD PTR [ebp+0x8]
   0x08049bcf <+70>:	push   0x804ece0
   0x08049bd4 <+75>:	push   0x804b8aa
   0x08049bd9 <+80>:	push   0x800
   0x08049bde <+85>:	lea    eax,[ebp-0x810]
   0x08049be4 <+91>:	push   eax
   0x08049be5 <+92>:	call   0x8049180 <snprintf@plt>
   0x08049bea <+97>:	add    esp,0x20
   0x08049bed <+100>:	sub    esp,0x8
   0x08049bf0 <+103>:	push   0x804b8c8
   0x08049bf5 <+108>:	push   0x804b8cb
   0x08049bfa <+113>:	call   0x8049160 <fopen@plt>
   0x08049bff <+118>:	add    esp,0x10
   0x08049c02 <+121>:	mov    DWORD PTR [ebp-0xc],eax
   0x08049c05 <+124>:	cmp    DWORD PTR [ebp-0xc],0x0
   0x08049c09 <+128>:	jne    0x8049c1a <print_key+145>
   0x08049c0b <+130>:	sub    esp,0x8
   0x08049c0e <+133>:	push   0x804b8d8
   0x08049c13 <+138>:	push   0x1
   0x08049c15 <+140>:	call   0x80490a0 <err@plt>
   0x08049c1a <+145>:	sub    esp,0x8
   0x08049c1d <+148>:	push   DWORD PTR [ebp-0xc]
   0x08049c20 <+151>:	lea    eax,[ebp-0x810]
   0x08049c26 <+157>:	push   eax
   0x08049c27 <+158>:	call   0x80491c0 <fputs@plt>
   0x08049c2c <+163>:	add    esp,0x10
   0x08049c2f <+166>:	sub    esp,0xc
   0x08049c32 <+169>:	push   0x804b905
   0x08049c37 <+174>:	call   0x80490e0 <puts@plt>
   0x08049c3c <+179>:	add    esp,0x10
   0x08049c3f <+182>:	push   DWORD PTR [ebp-0xc]
   0x08049c42 <+185>:	push   0x3ff
   0x08049c47 <+190>:	push   0x1
   0x08049c49 <+192>:	lea    eax,[ebp-0xc10]
   0x08049c4f <+198>:	push   eax
   0x08049c50 <+199>:	call   0x80490c0 <fread@plt>
   0x08049c55 <+204>:	add    esp,0x10
   0x08049c58 <+207>:	mov    DWORD PTR [ebp-0x10],eax
   0x08049c5b <+210>:	lea    edx,[ebp-0xc10]
   0x08049c61 <+216>:	mov    eax,DWORD PTR [ebp-0x10]
   0x08049c64 <+219>:	add    eax,edx
   0x08049c66 <+221>:	mov    BYTE PTR [eax],0x0
   0x08049c69 <+224>:	sub    esp,0x8
   0x08049c6c <+227>:	lea    eax,[ebp-0xc10]
   0x08049c72 <+233>:	push   eax
   0x08049c73 <+234>:	push   0x804b919
   0x08049c78 <+239>:	call   0x8049040 <printf@plt>
   0x08049c7d <+244>:	add    esp,0x10
   0x08049c80 <+247>:	cmp    DWORD PTR [ebp-0x10],0x3fe
   0x08049c87 <+254>:	jbe    0x8049c8b <print_key+258>
   0x08049c89 <+256>:	jmp    0x8049c3f <print_key+182>
   0x08049c8b <+258>:	nop
   0x08049c8c <+259>:	sub    esp,0xc
   0x08049c8f <+262>:	push   0xa
   0x08049c91 <+264>:	call   0x8049190 <putchar@plt>
   0x08049c96 <+269>:	add    esp,0x10
   0x08049c99 <+272>:	sub    esp,0xc
   0x08049c9c <+275>:	push   DWORD PTR [ebp-0xc]
   0x08049c9f <+278>:	call   0x8049070 <fclose@plt>
   0x08049ca4 <+283>:	add    esp,0x10
   0x08049ca7 <+286>:	nop
   0x08049ca8 <+287>:	leave
   0x08049ca9 <+288>:	ret



   


