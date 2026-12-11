## Description
So hmm. This phase doesn't have a corresponding function in the bomb binary. 

But looking at the strings output of the bomb binary, we can see 
there is a string that mentions it: 

```
382c Curses, you've found the secret phase!
```
now, let's see where the binary uses this string. 

```bash
lab01@cs6265:~$ objdump -M intel -d ./bomb | grep -B 40  "82c"
 8049add:	6a 08                	push   0x8
 8049adf:	e8 1c f6 ff ff       	call   8049100 <exit@plt>

08049ae4 <phase_defused>:
 8049ae4:	55                   	push   ebp
 8049ae5:	89 e5                	mov    ebp,esp
 8049ae7:	83 ec 68             	sub    esp,0x68
 8049aea:	83 ec 0c             	sub    esp,0xc
 8049aed:	6a 01                	push   0x1
 8049aef:	e8 32 ff ff ff       	call   8049a26 <notify>
 8049af4:	83 c4 10             	add    esp,0x10
 8049af7:	a1 64 ec 04 08       	mov    eax,ds:0x804ec64
 8049afc:	83 f8 08             	cmp    eax,0x8
 8049aff:	0f 85 81 00 00 00    	jne    8049b86 <phase_defused+0xa2>
 8049b05:	a1 64 ec 04 08       	mov    eax,ds:0x804ec64
 8049b0a:	83 c0 01             	add    eax,0x1
 8049b0d:	a3 64 ec 04 08       	mov    ds:0x804ec64,eax
 8049b12:	83 ec 0c             	sub    esp,0xc
 8049b15:	8d 45 a4             	lea    eax,[ebp-0x5c]
 8049b18:	50                   	push   eax
 8049b19:	8d 45 9c             	lea    eax,[ebp-0x64]
 8049b1c:	50                   	push   eax
 8049b1d:	8d 45 a0             	lea    eax,[ebp-0x60]
 8049b20:	50                   	push   eax
 8049b21:	68 17 b8 04 08       	push   0x804b817
 8049b26:	68 b0 e7 04 08       	push   0x804e7b0
 8049b2b:	e8 20 f6 ff ff       	call   8049150 <__isoc99_sscanf@plt>
 8049b30:	83 c4 20             	add    esp,0x20
 8049b33:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
 8049b36:	83 7d f4 03          	cmp    DWORD PTR [ebp-0xc],0x3
 8049b3a:	75 4a                	jne    8049b86 <phase_defused+0xa2>
 8049b3c:	83 ec 08             	sub    esp,0x8
 8049b3f:	68 20 b8 04 08       	push   0x804b820
 8049b44:	8d 45 a4             	lea    eax,[ebp-0x5c]
 8049b47:	50                   	push   eax
 8049b48:	e8 fc fb ff ff       	call   8049749 <strings_not_equal>
 8049b4d:	83 c4 10             	add    esp,0x10
 8049b50:	85 c0                	test   eax,eax
 8049b52:	75 32                	jne    8049b86 <phase_defused+0xa2>
 8049b54:	83 ec 0c             	sub    esp,0xc
 8049b57:	68 2c b8 04 08       	push   0x804b82c        # found a match!
```

Hmm. Interesting. So the phase_defused function that is being called each time is actually hiding  something. Let's look at the entire function

```bash
phase_defused:
   0x08049ae4 <+0>:	    push   ebp
   0x08049ae5 <+1>:	    mov    ebp,esp
   0x08049ae7 <+3>:	    sub    esp,0x68
   0x08049aea <+6>:	    sub    esp,0xc
   0x08049aed <+9>:	    push   0x1
   0x08049aef <+11>:	call   0x8049a26 <notify>
   0x08049af4 <+16>:	add    esp,0x10
   0x08049af7 <+19>:	mov    eax,ds:0x804ec64 ; phase counter
   0x08049afc <+24>:	cmp    eax,0x8          
   0x08049aff <+27>:	jne    0x8049b86 <phase_defused+162>    ; if phase_counter != 8, return. 
   0x08049b05 <+33>:	mov    eax,ds:0x804ec64                 ; if phase counter == 8, continue
   0x08049b0a <+38>:	add    eax,0x1                          ; increment phase counter to 9 
   0x08049b0d <+41>:	mov    ds:0x804ec64,eax                 ; store incremented phase counter
   0x08049b12 <+46>:	sub    esp,0xc
   0x08049b15 <+49>:	lea    eax,[ebp-0x5c]         ; eax = &string1
   0x08049b18 <+52>:	push   eax                              ; push &local_5c
   0x08049b19 <+53>:	lea    eax,[ebp-0x64]         ; &num2
   0x08049b1c <+56>:	push   eax
   0x08049b1d <+57>:	lea    eax,[ebp-0x60]        ; &num1
   0x08049b20 <+60>:	push   eax
   0x08049b21 <+61>:	push   0x804b817            ; push "%d %d %s"
   0x08049b26 <+66>:	push   0x804e7b0            ; push input string+400 offset           
   0x08049b2b <+71>:	call   0x8049150 <__isoc99_sscanf@plt>
   0x08049b30 <+76>:	add    esp,0x20         
   0x08049b33 <+79>:	mov    DWORD PTR [ebp-0xc],eax 
   0x08049b36 <+82>:	cmp    DWORD PTR [ebp-0xc],0x3
   0x08049b3a <+86>:	jne    0x8049b86 <phase_defused+162> ; if num_inputs != 3, return
   0x08049b3c <+88>:	sub    esp,0x8
   0x08049b3f <+91>:	push   0x804b820
   0x08049b44 <+96>:	lea    eax,[ebp-0x5c]
   0x08049b47 <+99>:	push   eax
   0x08049b48 <+100>:	call   0x8049749 <strings_not_equal> strings_not_equal(string1, "OpenSesame!")
   0x08049b4d <+105>:	add    esp,0x10
   0x08049b50 <+108>:	test   eax,eax
   0x08049b52 <+110>:	jne    0x8049b86 <phase_defused+162>
   0x08049b54 <+112>:	sub    esp,0xc
   0x08049b57 <+115>:	push   0x804b82c
   0x08049b5c <+120>:	call   0x80490e0 <puts@plt> ; Curses, you've found the secret phase!
   0x08049b61 <+125>:	add    esp,0x10
   0x08049b64 <+128>:	sub    esp,0xc
   0x08049b67 <+131>:	push   0x804b854
   0x08049b6c <+136>:	call   0x80490e0 <puts@plt> ; But finding it and solving it are quite different...
   0x08049b71 <+141>:	add    esp,0x10
   0x08049b74 <+144>:	call   0x804a1dc <secret_phase>
   0x08049b79 <+149>:	sub    esp,0xc
   0x08049b7c <+152>:	push   0x1
   0x08049b7e <+154>:	call   0x8049a26 <notify>
   0x08049b83 <+159>:	add    esp,0x10
   0x08049b86 <+162>:	nop
   0x08049b87 <+163>:	leave
   0x08049b88 <+164>:	ret
```

Voila! there is a function called secret_phase. First, how do we get to it? Phase_defused is called after each phase runs. 
It seems like it checks when phase_counter is 8 (after we defuse phase 8), it increments the counter to 9, 
and then it checks in input_string+400 offset (address 0x804e7b0) for a specific input. 
So, let's set a breakpoint at phase_defused, defuse all 8 phases, 
and then see what is at address 0x804e7b0.

```
Breakpoint 4, 0x08049b05 in phase_defused ()
LEGEND: STACK | HEAP | CODE | DATA | WX | RODATA
─────────────────────────────────────────[ REGISTERS / show-flags off / show-compact-regs off ]──────────────────────────────────────────
*EAX  8
 EBX  0xffd9c570 ◂— 1
*ECX  0xffffffb8
*EDX  0xa
 EDI  0xee06db60 (_rtld_global_ro) ◂— 0
 ESI  0xffd9c62c —▸ 0xffd9e6fe ◂— 'SHELL=/bin/bash'
*EBP  0xffd9c548 —▸ 0xffd9c558 ◂— 0
*ESP  0xffd9c4e0 —▸ 0x804e850 (input_strings+560) ◂— '2 3 6 4 1 5'
*EIP  0x8049b05 (phase_defused+33) ◂— mov eax, dword ptr [0x804ec64]
───────────────────────────────────────────────────[ DISASM / i386 / set emulate on ]────────────────────────────────────────────────────
 ► 0x8049b05 <phase_defused+33>    mov    eax, dword ptr [cur_phase]     EAX, [cur_phase] => 8
   0x8049b0a <phase_defused+38>    add    eax, 1                         EAX => 9 (8 + 1)
   0x8049b0d <phase_defused+41>    mov    dword ptr [cur_phase], eax     [cur_phase] <= 9
   0x8049b12 <phase_defused+46>    sub    esp, 0xc                       ESP => 0xffd9c4d4 (0xffd9c4e0 - 0xc)
   0x8049b15 <phase_defused+49>    lea    eax, [ebp - 0x5c]              EAX => 0xffd9c4ec —▸ 0x8049857 (blank_line+13) ◂— mov ecx, dword ptr [eax]
   0x8049b18 <phase_defused+52>    push   eax
   0x8049b19 <phase_defused+53>    lea    eax, [ebp - 0x64]              EAX => 0xffd9c4e4 —▸ 0xffd9c508 ◂— 2
   0x8049b1c <phase_defused+56>    push   eax
   0x8049b1d <phase_defused+57>    lea    eax, [ebp - 0x60]              EAX => 0xffd9c4e8 —▸ 0xede1f4f9 (__ctype_b_loc+9) ◂— add eax, 0x1fc93b
   0x8049b20 <phase_defused+60>    push   eax
   0x8049b21 <phase_defused+61>    push   0x804b817
────────────────────────────────────────────────────────────────[ STACK ]────────────────────────────────────────────────────────────────
00:0000│ esp 0xffd9c4e0 —▸ 0x804e850 (input_strings+560) ◂— '2 3 6 4 1 5'
01:0004│-064 0xffd9c4e4 —▸ 0xffd9c508 ◂— 2
02:0008│-060 0xffd9c4e8 —▸ 0xede1f4f9 (__ctype_b_loc+9) ◂— add eax, 0x1fc93b
03:000c│-05c 0xffd9c4ec —▸ 0x8049857 (blank_line+13) ◂— mov ecx, dword ptr [eax]
04:0010│-058 0xffd9c4f0 —▸ 0x804e4d4 (node2) ◂— 0x127
05:0014│-054 0xffd9c4f4 —▸ 0x804e4c8 (node3) ◂— 0x144
06:0018│-050 0xffd9c4f8 —▸ 0x804e4a4 (node6) ◂— 0x250
07:001c│-04c 0xffd9c4fc —▸ 0x804e4bc (node4) ◂— 0x31e
──────────────────────────────────────────────────────────────[ BACKTRACE ]──────────────────────────────────────────────────────────────
 ► 0 0x8049b05 phase_defused+33
   1 0x80495f7 main+769
   2 0xede0fcb9 __libc_start_call_main+121
   3 0xede0fd7c __libc_start_main+140
   4 0x8049208 _start+40
─────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
pwndbg> x/s 0x804e7b0
0x804e7b0 <input_strings+400>:	"1 11" # so we see it's the input for phase 9. 
```


Based on the above, perhaps if we input "1 11 OpenSesame!" for phase 6, we can trigger the secret phase. Let's try it out. 
Yes, that works. 



```
secret_phase:
   0x0804a1dc <+0>:	    push   ebp
   0x0804a1dd <+1>:	    mov    ebp,esp
   0x0804a1df <+3>:	    sub    esp,0x18
   0x0804a1e2 <+6>:	    call   0x80498e3 <read_line>
   0x0804a1e7 <+11>:	mov    DWORD PTR [ebp-0xc],eax ; store input string
   0x0804a1ea <+14>:	sub    esp,0xc              ; prepare stack for atoi
   0x0804a1ed <+17>:	push   DWORD PTR [ebp-0xc]  ; push input string
   0x0804a1f0 <+20>:	call   0x80491b0 <atoi@plt>  ; convert to integer
   0x0804a1f5 <+25>:	add    esp,0x10          ; clean up stack
   0x0804a1f8 <+28>:	mov    DWORD PTR [ebp-0x10],eax ; store integer in local variable
   0x0804a1fb <+31>:	cmp    DWORD PTR [ebp-0x10],0x0  ; check if parsed_integer < 0
   0x0804a1ff <+35>:	jle    0x804a20a <secret_phase+46> ; if <= 0, explode
   0x0804a201 <+37>:	cmp    DWORD PTR [ebp-0x10],0x3e9  ; check if parsed_integer > 1001
   0x0804a208 <+44>:	jle    0x804a20f <secret_phase+51> ; if <= 1001, continue
   0x0804a20a <+46>:	call   0x8049a92 <explode_bomb>   ; else explode
   0x0804a20f <+51>:	sub    esp,0x8        ; prepare stack for fun7
   0x0804a212 <+54>:	push   DWORD PTR [ebp-0x10] ; push parsed_integer 
   0x0804a215 <+57>:	push   0x804e594        ; push global var n1 
   0x0804a21a <+62>:	call   0x804a179 <fun7>    ; call fun7(n1, parsed_integer)
   0x0804a21f <+67>:	add    esp,0x10             ; clean up stack
   0x0804a222 <+70>:	mov    DWORD PTR [ebp-0x14],eax ; store result of fun7 in local variable
   0x0804a225 <+73>:	cmp    DWORD PTR [ebp-0x14],0x5  ; check if fun7 result == 5
   0x0804a229 <+77>:	je     0x804a230 <secret_phase+84> ; if yes, print success message and print key
   0x0804a22b <+79>:	call   0x8049a92 <explode_bomb>  ; else explode
   0x0804a230 <+84>:	sub    esp,0xc
   0x0804a233 <+87>:	push   0x804b9a4
   0x0804a238 <+92>:	call   0x80490e0 <puts@plt>
   0x0804a23d <+97>:	add    esp,0x10
   0x0804a240 <+100>:	sub    esp,0xc
   0x0804a243 <+103>:	push   DWORD PTR [ebp-0xc]
   0x0804a246 <+106>:	call   0x8049b89 <print_key>
   0x0804a24b <+111>:	add    esp,0x10
   0x0804a24e <+114>:	call   0x8049ae4 <phase_defused>
   0x0804a253 <+119>:	nop
   0x0804a254 <+120>:	leave
   0x0804a255 <+121>:	ret
```

Okay. So the secret_phase function reads a line of input, converts it to an integer, and makes sure its > 0 and <= 1001. 
Then it calls fun7 with a global variable n1 (address 0x804e594) and the parsed integer. 

examining memory at n1, we see: 
```
pwndbg> x/5wx 0x0804e594
0x804e594 <n1>:	0x00000024	0x0804e588	0x0804e57c	0x0000000a
0x804e5a4 <array.0+4>:	0x00000002
```
so n1 has 3 values. 
36 is the first one, then there are pointers to 0x0804e588 0x0804e57c



if the result of fun7 is 5, it prints a success message and calls print_key with the input string. 
Otherwise, it explodes the bomb.

So, what integer input will make fun7 return 5? 

Let's look at fun7. 

```
fun7:
   0x0804a179 <+0>:	    push   ebp
   0x0804a17a <+1>:	    mov    ebp,esp
   0x0804a17c <+3>:	    sub    esp,0x8
   0x0804a17f <+6>:	    cmp    DWORD PTR [ebp+0x8],0x0  ; check if first argument (n1) is 0 
   0x0804a183 <+10>:	jne    0x804a18c <fun7+19>      ; if(n1 == NULL) return 
   0x0804a185 <+12>:	mov    eax,0xffffffff           ; eax = -1
   0x0804a18a <+17>:	jmp    0x804a1da <fun7+97>      ; return -1
   0x0804a18c <+19>:	mov    eax,DWORD PTR [ebp+0x8]  ; eax = n1
   0x0804a18f <+22>:	mov    eax,DWORD PTR [eax]      ; eax = n1[0]
   0x0804a191 <+24>:	cmp    DWORD PTR [ebp+0xc],eax  ; compare parsed_integer with n1[0]
   0x0804a194 <+27>:	jge    0x804a1af <fun7+54>      ; if (parsed_integer >= n1.val) go right
   0x0804a196 <+29>:	mov    eax,DWORD PTR [ebp+0x8]  ; eax = n1
   0x0804a199 <+32>:	mov    eax,DWORD PTR [eax+0x4]  ; eax = n1.left
   0x0804a19c <+35>:	sub    esp,0x8                  
   0x0804a19f <+38>:	push   DWORD PTR [ebp+0xc]      ; push parsed_integer
   0x0804a1a2 <+41>:	push   eax                      ; push n1.left
   0x0804a1a3 <+42>:	call   0x804a179 <fun7>         ; fun7(n1.left, parsed_integer)
   0x0804a1a8 <+47>:	add    esp,0x10                 ; clean up stack
   0x0804a1ab <+50>:	add    eax,eax                  ; eax = 2 * fun7(n1.left, parsed_integer)
   0x0804a1ad <+52>:	jmp    0x804a1da <fun7+97>      ; return 2 * fun7(n1.left, parsed_integer)
   0x0804a1af <+54>:	mov    eax,DWORD PTR [ebp+0x8]  ; R: eax = n1 
   0x0804a1b2 <+57>:	mov    eax,DWORD PTR [eax]      ; eax = n1.val
   0x0804a1b4 <+59>:	cmp    DWORD PTR [ebp+0xc],eax  ; compare val with parsed_integer
   0x0804a1b7 <+62>:	jne    0x804a1c0 <fun7+71>      ; if not equal, go right
   0x0804a1b9 <+64>:	mov    eax,0x0                  ; if equal, return 0
   0x0804a1be <+69>:	jmp    0x804a1da <fun7+97>      ; return 0
   0x0804a1c0 <+71>:	mov    eax,DWORD PTR [ebp+0x8]  ; R: eax = n1
   0x0804a1c3 <+74>:	mov    eax,DWORD PTR [eax+0x8]  ; eax = n1.right
   0x0804a1c6 <+77>:	sub    esp,0x8                  ;                   why subtract 8? to maintain stack alignment?
   0x0804a1c9 <+80>:	push   DWORD PTR [ebp+0xc]      ; push parsed_integer
   0x0804a1cc <+83>:	push   eax                      ; push n1.right   
   0x0804a1cd <+84>:	call   0x804a179 <fun7>         ; fun7(n1.right, parsed_integer)
   0x0804a1d2 <+89>:	add    esp,0x10                 ; clean up stack
   0x0804a1d5 <+92>:	add    eax,eax                  ; eax = 2 * fun7(n1.right, parsed_integer)
   0x0804a1d7 <+94>:	add    eax,0x1                  ; eax = 2 * fun7(n1.right, parsed_integer) + 1
   0x0804a1da <+97>:	leave
   0x0804a1db <+98>:	ret
```

```c 

struct node {
    int val;
    struct node* left;
    struct node* right;
};

int fun7(struct node* n1, int val) {
    if (n1 == NULL) {
        return -1;
    }
    if (val < n1->val) {
        return 2 * fun7(n1->left, val);
    } else if (val == n1->val) {
        return 0;
    } else {
        return 2 * fun7(n1->right, val) + 1;
    }
}
```

Okay. So fun7 is a recursive function that traverses a binary search tree. 
We know it's a BST because of the way it compares values and decides to go left or right.

The goal is to find an input integer that makes fun7 return 5.

So we must examine the tree structure and see which path leads to a return value of 5.


Output of nm -n bomb shows all the nodes in order: 
```
0804e4ec D n48
0804e4f8 D n46
0804e504 D n43
0804e510 D n42
0804e51c D n44
0804e528 D n47
0804e534 D n41
0804e540 D n45
0804e54c D n34
0804e558 D n31
0804e564 D n33
0804e570 D n32
0804e57c D n22
0804e588 D n21
0804e594 D n1
```


Using a GDB script, we can print out the entire nodes and their values. 
```
pwndbg> while ($n--)
 >x/3wx $p
 >set $p = $p + 12
 >end
0x804e4ec <n48>:	0x000003e9	0x00000000	0x00000000
0x804e4f8 <n46>:	0x0000002f	0x00000000	0x00000000
0x804e504 <n43>:	0x00000014	0x00000000	0x00000000
0x804e510 <n42>:	0x00000007	0x00000000	0x00000000
0x804e51c <n44>:	0x00000023	0x00000000	0x00000000
0x804e528 <n47>:	0x00000063	0x00000000	0x00000000
0x804e534 <n41>:	0x00000001	0x00000000	0x00000000
0x804e540 <n45>:	0x00000028	0x00000000	0x00000000
0x804e54c <n34>:	0x0000006b	0x0804e528	0x0804e4ec
0x804e558 <n31>:	0x00000006	0x0804e534	0x0804e510
0x804e564 <n33>:	0x0000002d	0x0804e540	0x0804e4f8
0x804e570 <n32>:	0x00000016	0x0804e504	0x0804e51c
0x804e57c <n22>:	0x00000032	0x0804e564	0x0804e54c
0x804e588 <n21>:	0x00000008	0x0804e558	0x0804e570
0x804e594 <n1>:	    0x00000024	0x0804e588	0x0804e57c
```
So we can reconstruct the tree as follows:
```
                 36
          /             \
         8               50
      /     \         /      \
     6       22     45       107
    / \     /  \   /  \     /    \
   1   7   20  35 40  47   99   1001

```

Now, let's trace the path to get a return value of 5. 
The way I think about it is whatever node we match, 
the value starts at 0, each edge multiplies by 2, and right edges add 1 after.  

so to go from 0 to 5. 
we must first follow a right edge to get 1, otherwise it stays at 0. 
then, if we can follow another right edge, that will give us 3 = 1*2 + 1. 
Then, we bust because following another edge will give us 6 or 7.

So move 2 must be a left edge. 

0 r 1 l 2 r 5 

Path length 3 means it must be at level 4, where 
the only one that works is node with value 47. 

## Exploit 
For phase 6, input: `1 11 OpenSesame!` to trigger the secret phase.
Then for the secret phase, input:
```
47
```