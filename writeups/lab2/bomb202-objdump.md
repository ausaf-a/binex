## Description

Seems this function involves a trick to try and make it harder to see what's happening in the disassembly.  

```
(in main): 
  401502:	e8 89 0a 00 00       	call   401f90 <usleep@plt+0xbb0>
```
we call this function for the phase which will push the return address onto the stack. 

```
Context after executing the above

args: 
    rdi: user_input

stack: 
rsp-----v 
+0x00    0x401502 (return address to somewhere in main)


code: 
phase_objdump:
>   401f90:	f3 0f 1e fa          	endbr64
    401f94:	eb 01                	jmp    401f97 <usleep@plt+0xbb7>
    401f96:	e9 e9 54 ff ff       	jmp    3f7484 <getenv@plt-0x9d8c>
    401f9b:	ff 0f                	dec    DWORD PTR [rdi]
    401f9d:	1f                   	(bad)
```

Here, we notice something interesting. Based on the disassembly, we jump to an address that is actually inside another instruction according to the disassembly. Let's continue tracing through. 

```
x/20i 0x401f97
   0x401f97:	jmp    0x401ef0
   0x401f9c:	nop    DWORD PTR [rax+0x0]
```
so we jump again to another memory address. 

```
   0x401ef0:	endbr64
   0x401ef4:	push   rbx
   0x401ef5:	mov    rbx,rdi
```

this seems to be an actual function, not just a redirection. we can see this because it actually pushes onto the stack to create a new frame. 

```
Context after executing the above:

args: 
    rdi: user_input
    rbx: user_input

stack: 
rsp-----v
+0x00    (saved rbx) 
+0x08    0x401502 (return address to somewhere in main)

code:
-->0x401ef8:	sub    rsp,0x10
   0x401efc:	mov    rax,QWORD PTR fs:0x28
   0x401f05:	mov    QWORD PTR [rsp+0x8],rax
   0x401f0a:	xor    eax,eax
   0x401f0c:	call   0x401810
```

Okay, so we call a function which basically checks the string length of user input, skipping the first character and adding it back.   

```
  401810:	f3 0f 1e fa          	endbr64
  401814:	80 3f 00             	cmp    BYTE PTR [rdi],0x0   # if user_input[0] == '\0'
  401817:	74 17                	je     401830 <usleep@plt+0x450>    return 0 
  401819:	48 83 ec 08          	sub    rsp,0x8  #else create space on stack
  40181d:	48 83 c7 01          	add    rdi,0x1  #move user input pointer forward
  401821:	e8 4a fa ff ff       	call   401270 <strlen@plt> check length of string[1:]
  401826:	48 83 c4 08          	add    rsp,0x8 #clean up stack
  40182a:	83 c0 01             	add    eax,0x1 # add skipped char
  40182d:	c3                   	ret            # return
  40182e:	66 90                	xchg   ax,ax
  401830:	31 c0                	xor    eax,eax
  401832:	c3                   	ret
```

Don't know why it does that, but okay. After it returns: 

```
   0x401f11:	cmp    eax,0x6
   0x401f14:	jne    0x401f78 # if length of user input is not 6, explode bomb
   0x401f16:	xor    eax,eax  # eax = 0
   0x401f18:	nop    DWORD PTR [rax+rax*1+0x0]
   0x401f20:	movzx  edx,BYTE PTR [rbx+rax*1] # edx = user_input[i]
   0x401f24:	and    edx,0xf                  # edx = user_input[i] & 0xf
   0x401f27:	movzx  edx,BYTE PTR [rdx+0x403980]  # edx = 403980[i] reading from an array
   0x401f2e:	mov    BYTE PTR [rsp+rax*1+0x1],dl  # store char from table rsp+0x1+rax
   0x401f32:	add    rax,0x1                      # increment rax
   0x401f36:	cmp    rax,0x6
   0x401f3a:	jne    0x401f20                     # loop until 6 characters have been decoded
   0x401f3c:	mov    esi,0x4031b4                 # arg 2 is from data segment "devils"
   0x401f41:	lea    rdi,[rsp+0x1]
   0x401f46:	mov    BYTE PTR [rsp+0x7],0x0       # null terminate the string
   0x401f4b:	call   0x401840                     # strcmp like function
   0x401f50:	test   eax,eax
   0x401f52:	jne    0x401f80                     # if not equal, explode
   0x401f54:	mov    edi,0x4031bb
   0x401f59:	call   0x401cd0                     # print key
   0x401f5e:	mov    rax,QWORD PTR [rsp+0x8]
   0x401f63:	sub    rax,QWORD PTR fs:0x28
   0x401f6c:	jne    0x401f87
   0x401f6e:	add    rsp,0x10
   0x401f72:	pop    rbx
   0x401f73:	ret
   0x401f74:	nop    DWORD PTR [rax+0x0]
   0x401f78:	call   0x401a80 ; call explode_bomb
   0x401f7d:	jmp    0x401f16
   0x401f7f:	nop
   0x401f80:	call   0x401a80 ; BOMB
   0x401f85:	jmp    0x401f54
   0x401f87:	call   0x401280 <__stack_chk_fail@plt>
```

Then, we explode if the input length is not 6. So we know it must be 6 characters. 

Then, it indexes into a global string "tsernfmolauidvby" using the rightmost two bytes of the user input characters, and stores the retrieved value in a new string on the stack.   

Then, it gives us the key if the decoded phrase matches ("devils"). 

so, if we look at the indices for devils in the global string, we get this: 

```python
[12, 2, 13, 11, 8, 1]
```
now, how can we craft input according to this key? we basically need to align with at a character which has 0 for the 16 bits on the right hand side. Looking at ascii table, we see '@' & 0xf == 0. 

We can use '@' as the offset to encode a string that will pass through stdin and read_line: 
```python
>>> [chr(ord('@')+x) for x in ans]
['L', 'B', 'M', 'K', 'H', 'A']
>>> [ord(c) & 0xf for c in 'LBMKHA']
[12, 2, 13, 11, 8, 1]
```

## Exploit
```
LBMKHA
```