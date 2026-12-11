## Description

```c
   0x4020d0:	endbr64
   0x4020d4:	push   r12
   0x4020d6:	xor    r12d,r12d
   0x4020d9:	push   rbp
   0x4020da:	mov    rbp,rdi
   0x4020dd:	push   rbx
   0x4020de:	mov    rdi,rbp
   0x4020e1:	xor    ebx,ebx
   0x4020e3:	sub    rsp,0x70
   0x4020e7:	movdqa xmm0,XMMWORD PTR [rip+0x18a1]        # move aaaaaaaaaaaaaaaa
   0x4020ef:	mov    rax,QWORD PTR fs:0x28
   0x4020f8:	mov    QWORD PTR [rsp+0x68],rax
   0x4020fd:	xor    eax,eax
   0x4020ff:	mov    DWORD PTR [rsp+0x60],0x61616161
   0x402107:	movaps XMMWORD PTR [rsp],xmm0
   0x40210b:	movaps XMMWORD PTR [rsp+0x10],xmm0
   0x402110:	movaps XMMWORD PTR [rsp+0x20],xmm0
   0x402115:	movaps XMMWORD PTR [rsp+0x30],xmm0
   0x40211a:	movaps XMMWORD PTR [rsp+0x40],xmm0
   0x40211f:	movaps XMMWORD PTR [rsp+0x50],xmm0
   0x402124:	call   0x401270 <strlen@plt>
   0x402129:	cmp    rbx,rax
   0x40212c:	jae    0x402175
   0x40212e:	xchg   ax,ax
   0x402130:	cmp    r12d,0x63
   0x402134:	ja     0x4021e0
   0x40213a:	movzx  eax,BYTE PTR [rbp+rbx*1+0x0]
   0x40213f:	sub    eax,0x2b
   0x402142:	cmp    al,0x13
   0x402144:	ja     0x402158
   0x402146:	movzx  eax,al
   0x402149:	notrack jmp QWORD PTR [rax*8+0x4038e0]
   0x402151:	nop    DWORD PTR [rax+0x0]
   0x402158:	call   0x401a80
   0x40215d:	cmp    BYTE PTR [rbp+rbx*1+0x0],0x2e
   0x402162:	je     0x402175
   0x402164:	mov    rdi,rbp
   0x402167:	add    rbx,0x1
   0x40216b:	call   0x401270 <strlen@plt>
   0x402170:	cmp    rbx,rax
   0x402173:	jb     0x402130
   0x402175:	mov    esi,0x4030b5
   0x40217a:	mov    edi,0x2
   0x40217f:	xor    eax,eax
   0x402181:	mov    rdx,rsp
   0x402184:	mov    BYTE PTR [rsp+0xa],0x0
   0x402189:	call   0x401370 <__printf_chk@plt>
   0x40218e:	mov    esi,0x4031ea
   0x402193:	mov    rdi,rsp
   0x402196:	call   0x4012e0 <strcmp@plt>
   0x40219b:	test   eax,eax
   0x40219d:	jne    0x402210
   0x40219f:	mov    edi,0x4031f4
   0x4021a4:	call   0x401cd0
   0x4021a9:	mov    rax,QWORD PTR [rsp+0x68]
   0x4021ae:	sub    rax,QWORD PTR fs:0x28
   0x4021b7:	jne    0x402217
   0x4021b9:	add    rsp,0x70
   0x4021bd:	pop    rbx
   0x4021be:	pop    rbp
   0x4021bf:	pop    r12
   0x4021c1:	ret
   0x4021c2:	nop    WORD PTR [rax+rax*1+0x0]
   0x4021c8:	add    r12d,0x1
   0x4021cc:	jmp    0x402164
   0x4021ce:	xchg   ax,ax
   0x4021d0:	sub    r12d,0x1
   0x4021d4:	jmp    0x402164
   0x4021d6:	cs nop WORD PTR [rax+rax*1+0x0]
   0x4021e0:	call   0x401a80
   0x4021e5:	jmp    0x40213a
   0x4021ea:	nop    WORD PTR [rax+rax*1+0x0]
   0x4021f0:	movsxd rax,r12d
   0x4021f3:	sub    BYTE PTR [rsp+rax*1],0x1
   0x4021f7:	jmp    0x402164
   0x4021fc:	nop    DWORD PTR [rax+0x0]
   0x402200:	movsxd rax,r12d
   0x402203:	add    BYTE PTR [rsp+rax*1],0x1
   0x402207:	jmp    0x402164
   0x40220c:	nop    DWORD PTR [rax+0x0]
   0x402210:	call   0x401a80
   0x402215:	jmp    0x40219f
   0x402217:	call   0x401280 <__stack_chk_fail@plt>
   0x40221c:	nop    DWORD PTR [rax+0x0]
```

So this is a simple brainfuck interpreter. it operates on memory that is initialized to 
"aaaaaaaaaaaaaaaa"
we have to transform it into:
"brainfuuu"

to get the flag. brainfuck we can just increment the letters and move along. to terminate the string we must do 97 decrements on the last character
## Exploit 

```
+>+++++++++++++++++>>++++++++>+++++++++++++>+++++>++++++++++++++++++++>++++++++++++++++++++>++++++++++++++++++++>-------------------------------------------------------------------------------------------------.
```