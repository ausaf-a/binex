## Description 

I got the disassembly of phase_list from gdb/pwndbg, and traced it through partially. Here are my notes:

```asm
phase_list:
   0x0804a032 <+0>:	    push   ebp
   0x0804a033 <+1>:	    mov    ebp,esp
   0x0804a035 <+3>:	    sub    esp,0x48
   0x0804a038 <+6>:	    mov    DWORD PTR [ebp-0x18],0x804e4e0   ; node_a in 0x18 
   0x0804a03f <+13>:	sub    esp,0x8                          ; 
   0x0804a042 <+16>:	lea    eax,[ebp-0x30]                   ; &array[6] 
   0x0804a045 <+19>:	push   eax                              
   0x0804a046 <+20>:	push   DWORD PTR [ebp+0x8]              ; user_input
   0x0804a049 <+23>:	call   0x80496c9 <read_six_numbers>     ; read_six_numbers(user_input, &array)
   0x0804a04e <+28>:	add    esp,0x10
   0x0804a051 <+31>:	mov    DWORD PTR [ebp-0x10],0x0         ; i = 0 
   0x0804a058 <+38>:	jmp    0x804a0a6 <phase_list+116>       ; goto B1
   0x0804a05a <+40>:	mov    eax,DWORD PTR [ebp-0x10]         ; WHILE
   0x0804a05d <+43>:	mov    eax,DWORD PTR [ebp+eax*4-0x30]   ; eax = array[i]
   0x0804a061 <+47>:	test   eax,eax                          
   0x0804a063 <+49>:	jle    0x804a071 <phase_list+63>    ;   Each element of the array must be >0 or it will explode 
   0x0804a065 <+51>:	mov    eax,DWORD PTR [ebp-0x10]     ; 
   0x0804a068 <+54>:	mov    eax,DWORD PTR [ebp+eax*4-0x30]   
   0x0804a06c <+58>:	cmp    eax,0x6                      ; each element must be <= 6 or it will explode
   0x0804a06f <+61>:	jle    0x804a076 <phase_list+68>    ; 
   0x0804a071 <+63>:	call   0x8049a92 <explode_bomb>     ;
   0x0804a076 <+68>:	mov    eax,DWORD PTR [ebp-0x10]     ; 
   0x0804a079 <+71>:	add    eax,0x1                      ; 
   0x0804a07c <+74>:	mov    DWORD PTR [ebp-0x14],eax     ; j = i+1
   0x0804a07f <+77>:	jmp    0x804a09c <phase_list+106>   ; make sure everything is between 1
   0x0804a081 <+79>:	mov    eax,DWORD PTR [ebp-0x10]     ; eax = i 
   0x0804a084 <+82>:	mov    edx,DWORD PTR [ebp+eax*4-0x30]   ; edx = array[i]
   0x0804a088 <+86>:	mov    eax,DWORD PTR [ebp-0x14]     ; eax = j (i+1) 
   0x0804a08b <+89>:	mov    eax,DWORD PTR [ebp+eax*4-0x30]   ; eax = array[j]
   0x0804a08f <+93>:	cmp    edx,eax                      ; compare array[i] with array[j]
   0x0804a091 <+95>:	jne    0x804a098 <phase_list+102>   ; 
   0x0804a093 <+97>:	call   0x8049a92 <explode_bomb>     ; if array[i] == array[j] explode
   0x0804a098 <+102>:	add    DWORD PTR [ebp-0x14],0x1     ;  j += 1
   0x0804a09c <+106>:	cmp    DWORD PTR [ebp-0x14],0x5     ; 
   0x0804a0a0 <+110>:	jle    0x804a081 <phase_list+79>    ; if j <= 5
   0x0804a0a2 <+112>:	add    DWORD PTR [ebp-0x10],0x1     ; i++ 
   0x0804a0a6 <+116>:	cmp    DWORD PTR [ebp-0x10],0x5     ; B1
   0x0804a0aa <+120>:	jle    0x804a05a <phase_list+40>    ; if i <= 5 GOTO WHILE
   0x0804a0ac <+122>:	mov    DWORD PTR [ebp-0x10],0x0     ; done checking uniqueness. i = 0
   0x0804a0b3 <+129>:	jmp    0x804a0eb <phase_list+185>   ; 
   0x0804a0b5 <+131>:	mov    eax,DWORD PTR [ebp-0x18]     ; 131. eax = node_a
   0x0804a0b8 <+134>:	mov    DWORD PTR [ebp-0xc],eax      ; node_b = node_a
   0x0804a0bb <+137>:	mov    DWORD PTR [ebp-0x14],0x1     ; j = 1
   0x0804a0c2 <+144>:	jmp    0x804a0d1 <phase_list+159>   ; GOTO 159
   0x0804a0c4 <+146>:	mov    eax,DWORD PTR [ebp-0xc]      ; 146. eax = localC
   0x0804a0c7 <+149>:	mov    eax,DWORD PTR [eax+0x8]      ; eax = localC[1] (value of node)
   0x0804a0ca <+152>:	mov    DWORD PTR [ebp-0xc],eax      ; localC = localC.value
   0x0804a0cd <+155>:	add    DWORD PTR [ebp-0x14],0x1     ; j += 1 
   0x0804a0d1 <+159>:	mov    eax,DWORD PTR [ebp-0x10]         ; 159 eax = i 
   0x0804a0d4 <+162>:	mov    eax,DWORD PTR [ebp+eax*4-0x30]   ;eax=array[i]   
   0x0804a0d8 <+166>:	cmp    DWORD PTR [ebp-0x14],eax         ;  cmp[]
   0x0804a0db <+169>:	jl     0x804a0c4 <phase_list+146>       ; if j < array[i] GOTO 146
   0x0804a0dd <+171>:	mov    eax,DWORD PTR [ebp-0x10]
   0x0804a0e0 <+174>:	mov    edx,DWORD PTR [ebp-0xc]
   0x0804a0e3 <+177>:	mov    DWORD PTR [ebp+eax*4-0x48],edx
   0x0804a0e7 <+181>:	add    DWORD PTR [ebp-0x10],0x1
   0x0804a0eb <+185>:	cmp    DWORD PTR [ebp-0x10],0x5    ;
   0x0804a0ef <+189>:	jle    0x804a0b5 <phase_list+131>   ; if i<=5 goto 131
   0x0804a0f1 <+191>:	mov    eax,DWORD PTR [ebp-0x48]
   0x0804a0f4 <+194>:	mov    DWORD PTR [ebp-0x18],eax
   0x0804a0f7 <+197>:	mov    eax,DWORD PTR [ebp-0x18]
   0x0804a0fa <+200>:	mov    DWORD PTR [ebp-0xc],eax
   0x0804a0fd <+203>:	mov    DWORD PTR [ebp-0x10],0x1
   0x0804a104 <+210>:	jmp    0x804a120 <phase_list+238>
   0x0804a106 <+212>:	mov    eax,DWORD PTR [ebp-0x10]
   0x0804a109 <+215>:	mov    edx,DWORD PTR [ebp+eax*4-0x48]
   0x0804a10d <+219>:	mov    eax,DWORD PTR [ebp-0xc]
   0x0804a110 <+222>:	mov    DWORD PTR [eax+0x8],edx
   0x0804a113 <+225>:	mov    eax,DWORD PTR [ebp-0xc]
   0x0804a116 <+228>:	mov    eax,DWORD PTR [eax+0x8]
   0x0804a119 <+231>:	mov    DWORD PTR [ebp-0xc],eax
   0x0804a11c <+234>:	add    DWORD PTR [ebp-0x10],0x1
   0x0804a120 <+238>:	cmp    DWORD PTR [ebp-0x10],0x5
   0x0804a124 <+242>:	jle    0x804a106 <phase_list+212>
   0x0804a126 <+244>:	mov    eax,DWORD PTR [ebp-0xc]
   0x0804a129 <+247>:	mov    DWORD PTR [eax+0x8],0x0
   0x0804a130 <+254>:	mov    eax,DWORD PTR [ebp-0x18]
   0x0804a133 <+257>:	mov    DWORD PTR [ebp-0xc],eax
   0x0804a136 <+260>:	mov    DWORD PTR [ebp-0x10],0x0
   0x0804a13d <+267>:	jmp    0x804a162 <phase_list+304>
   0x0804a13f <+269>:	mov    eax,DWORD PTR [ebp-0xc]
   0x0804a142 <+272>:	mov    edx,DWORD PTR [eax]      ; edx = localC[0] (value of node)
   0x0804a144 <+274>:	mov    eax,DWORD PTR [ebp-0xc]  ; 
   0x0804a147 <+277>:	mov    eax,DWORD PTR [eax+0x8]  ; eax = localC[2] (next pointer)
   0x0804a14a <+280>:	mov    eax,DWORD PTR [eax]      ; eax = [localC[2]][0] (value of next node)
   0x0804a14c <+282>:	cmp    edx,eax                  ; compare value of current node with value of next node
   0x0804a14e <+284>:	jle    0x804a155 <phase_list+291>   ; if current node value <= next node value, continue
   0x0804a150 <+286>:	call   0x8049a92 <explode_bomb> ; else explode
   0x0804a155 <+291>:	mov    eax,DWORD PTR [ebp-0xc]
   0x0804a158 <+294>:	mov    eax,DWORD PTR [eax+0x8]
   0x0804a15b <+297>:	mov    DWORD PTR [ebp-0xc],eax
   0x0804a15e <+300>:	add    DWORD PTR [ebp-0x10],0x1
   0x0804a162 <+304>:	cmp    DWORD PTR [ebp-0x10],0x4
   0x0804a166 <+308>:	jle    0x804a13f <phase_list+269>
   0x0804a168 <+310>:	sub    esp,0xc
   0x0804a16b <+313>:	push   DWORD PTR [ebp+0x8]
   0x0804a16e <+316>:	call   0x8049b89 <print_key>
   0x0804a173 <+321>:	add    esp,0x10
   0x0804a176 <+324>:	nop
   0x0804a177 <+325>:	leave
   0x0804a178 <+326>:	ret
```

Okay, so just looking at the first part, we read 6 numbers and enforce
 each number must be > 0 and <= 6 or the bomb explodes. 

Then there is a double loop that seems to be using two pointers to check 
that there are no duplicates in the 6 numbers or the bomb explodes. 

Then, we are doing some stuff with a linked list. from the output of nm -n ./bomb, we can see there are 6 nodes declared globally
```
0804e4a4 D node6
0804e4b0 D node5
0804e4bc D node4
0804e4c8 D node3
0804e4d4 D node2
0804e4e0 D node1
```
The nodes are stored contiguously, and each one is spaced by 0xC (12) bytes.
examining memory at nodes reveals a pattern: 
```
pwndbg> x/3wx 0x0804e4a4
0x804e4a4 <node6>:	0x00000250	0x00000006	0x00000000
pwndbg> x/3wx 0x0804e4b0
0x804e4b0 <node5>:	0x000003df	0x00000005	0x0804e4a4
pwndbg> x/3wx 0x0804e4bc
0x804e4bc <node4>:	0x0000031e	0x00000004	0x0804e4b0
pwndbg> x/3wx 0x0804e4c8
0x804e4c8 <node3>:	0x00000144	0x00000003	0x0804e4bc
pwndbg> x/3wx 0x0804e4d4
0x804e4d4 <node2>:	0x00000127	0x00000002	0x0804e4c8
pwndbg> x/3wx 0x0804e4e0
0x804e4e0 <node1>:	0x00000351	0x00000001	0x0804e4d4
```

The first value is some number, 2nd value matches with the node ID, and third value points to another 
node.

so the structure of each node is:
```c
struct node {
    int value;      // 4 bytes
    int index;      // 4 bytes
    struct node *next; // 4 bytes
}
```
each node just points to the next node, and the last node points to NULL. Standard singly linked list.


So instead of just tracing the entire thing, since it is quite tedious, I looked at the part towards the end where 
the bomb is exploded. The comparison logic right before basically looks at the value of the current node, and the value of the next node. 
Using JLE, it enforces a constraint that the current node's value must be <= next node's value, or the bomb explodes.

So basically we need to provide the correct sorting order of the 6 nodes so that the list is sorted in ascending order by value.
Looking at the values in decimal: 

```
pwndbg> x/3wd 0x0804e4a4
0x804e4a4 <node6>:	592	6	0
pwndbg> x/3wd 0x0804e4b0
0x804e4b0 <node5>:	991	5	134538404
pwndbg> x/3wd 0x0804e4bc
0x804e4bc <node4>:	798	4	134538416
pwndbg> x/3wd 0x0804e4c8
0x804e4c8 <node3>:	324	3	134538428
pwndbg> x/3wd 0x804e4d4
0x804e4d4 <node2>:	295	2	134538440
pwndbg> x/3wd 0x804e4e0
0x804e4e0 <node1>:	849	1	134538452
``` 

So if we put node IDs in ascending order, we get: 

```
2(295), 3(324), 6(592), 4(798), 1(849), 5(991)
```
I wasn't 100 percent sure if this would work, but since I'm using pwndbg and set a breakpoint on explode_bomb, I just tested it out and it worked. 
Phew. 

## Exploit

```
2 3 6 4 1 5
```

