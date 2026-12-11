## Description

this one took me a really long time.... :0 

i reversed the phase_binary as well as the fun4 by first looking at the disassembly. My comments are below: 

```asm
func4:
   0x08049eba <+0>:	push   ebp                          ; function prologue
   0x08049ebb <+1>:	mov    ebp,esp
   0x08049ebd <+3>:	sub    esp,0x18
   0x08049ec0 <+6>:	mov    eax,DWORD PTR [ebp+0x10]      ; eax = high (14)
   0x08049ec3 <+9>:	sub    eax,DWORD PTR [ebp+0xc]       ; eax = high - low = 14
   0x08049ec6 <+12>:	mov    edx,eax                       ; edx = high - low = 14
   0x08049ec8 <+14>:	shr    edx,0x1f                      ; edx = (high - low) >> 31 = 0  (check if even or odd)
   0x08049ecb <+17>:	add    eax,edx                       ; eax = (high - low) + ((high - low) >> 31)
   0x08049ecd <+19>:	sar    eax,1                         ; eax = ((high - low) + ((high - low) >> 31)) / 2 = mid 
   0x08049ecf <+21>:	mov    edx,eax                       ; edx = mid 
   0x08049ed1 <+23>:	mov    eax,DWORD PTR [ebp+0xc]       ; eax = low
   0x08049ed4 <+26>:	add    eax,edx                       ; eax = low + mid 
   0x08049ed6 <+28>:	mov    DWORD PTR [ebp-0xc],eax       ; mid = low + mid
   0x08049ed9 <+31>:	mov    eax,DWORD PTR [ebp-0xc]       ; eax = mid
   0x08049edc <+34>:	cmp    eax,DWORD PTR [ebp+0x8]       ; cmp mid, num1
   0x08049edf <+37>:	jle    0x8049f00 <func4+70>          ; if mid <= num1 then goto 70 (search in right half)
   0x08049ee1 <+39>:	mov    eax,DWORD PTR [ebp-0xc]       ; search left half (inclusive): eax = high
   0x08049ee4 <+42>:	sub    eax,0x1                       ; eax = high - 1
   0x08049ee7 <+45>:	sub    esp,0x4
   0x08049eea <+48>:	push   eax                             
   0x08049eeb <+49>:	push   DWORD PTR [ebp+0xc]
   0x08049eee <+52>:	push   DWORD PTR [ebp+0x8]
   0x08049ef1 <+55>:	call   0x8049eba <func4>            ; eax = func4(num1, low, mid-1) (search in left half)
   0x08049ef6 <+60>:	add    esp,0x10
   0x08049ef9 <+63>:	mov    edx,DWORD PTR [ebp-0xc]      ; edx = mid 
   0x08049efc <+66>:	add    eax,edx                      ; eax = func4_result + mid
   0x08049efe <+68>:	jmp    0x8049f2a <func4+112>        ; return result+mid
   0x08049f00 <+70>:	mov    eax,DWORD PTR [ebp-0xc]      ; search right half: eax = mid 
   0x08049f03 <+73>:	cmp    eax,DWORD PTR [ebp+0x8]      ; cmp a, num1 
   0x08049f06 <+76>:	jge    0x8049f27 <func4+109>        ; if mid >= num1, return
   0x08049f08 <+78>:	mov    eax,DWORD PTR [ebp-0xc]      ; eax = mid 
   0x08049f0b <+81>:	add    eax,0x1                      ; eax = mid+1
   0x08049f0e <+84>:	sub    esp,0x4
   0x08049f11 <+87>:	push   DWORD PTR [ebp+0x10]         ; push high
   0x08049f14 <+90>:	push   eax                          ; push mid+1
   0x08049f15 <+91>:	push   DWORD PTR [ebp+0x8]          ; push num1
   0x08049f18 <+94>:	call   0x8049eba <func4>            ; func4(num1, mid+1, high) (search in right half)
   0x08049f1d <+99>:	add    esp,0x10               
   0x08049f20 <+102>:	mov    edx,DWORD PTR [ebp-0xc]   ; edx = mid
   0x08049f23 <+105>:	add    eax,edx                   ; eax = func4_result + mid
   0x08049f25 <+107>:	jmp    0x8049f2a <func4+112>     ; return
   0x08049f27 <+109>:	mov    eax,DWORD PTR [ebp-0xc]   ; eax = mid
   0x08049f2a <+112>:	leave
   0x08049f2b <+113>:	ret

phase_binary:
   0x08049f2c <+0>:	push   ebp
   0x08049f2d <+1>:	mov    ebp,esp
   0x08049f2f <+3>:	sub    esp,0x28
   0x08049f32 <+6>:	lea    eax,[ebp-0x1c]   ; &num2
   0x08049f35 <+9>:	push   eax
   0x08049f36 <+10>:	lea    eax,[ebp-0x18]   ; &num1
   0x08049f39 <+13>:	push   eax
   0x08049f3a <+14>:	push   0x804b97e     ; "%d %d"
   0x08049f3f <+19>:	push   DWORD PTR [ebp+0x8] ; user_input 
   0x08049f42 <+22>:	call   0x8049150 <__isoc99_sscanf@plt> ; sscanf(input, "%d %d", &num1, &num2)
   0x08049f47 <+27>:	add    esp,0x10
   0x08049f4a <+30>:	mov    DWORD PTR [ebp-0xc],eax      ; num_parsed
   0x08049f4d <+33>:	cmp    DWORD PTR [ebp-0xc],0x2      ; check if 2 numbers were parsed
   0x08049f51 <+37>:	jne    0x8049f62 <phase_binary+54>  ; if not, explode_bomb
   0x08049f53 <+39>:	mov    eax,DWORD PTR [ebp-0x18]     ; num1
   0x08049f56 <+42>:	test   eax,eax                      ; check if num1 >= 0
   0x08049f58 <+44>:	js     0x8049f62 <phase_binary+54>  ; if num1 < 0, explode_bomb
   0x08049f5a <+46>:	mov    eax,DWORD PTR [ebp-0x18]     ; num1
   0x08049f5d <+49>:	cmp    eax,0xe                      ; check if num1 <= 14 
   0x08049f60 <+52>:	jle    0x8049f67 <phase_binary+59>  ; if num1 > 14, explode_bomb
   0x08049f62 <+54>:	call   0x8049a92 <explode_bomb>
   0x08049f67 <+59>:	mov    DWORD PTR [ebp-0x10],0xb     ; local var = 11
   0x08049f6e <+66>:	mov    eax,DWORD PTR [ebp-0x18]     ; eax = num1
   0x08049f71 <+69>:	sub    esp,0x4                      ; align stack
   0x08049f74 <+72>:	push   0xe                          ; push 14 (high)
   0x08049f76 <+74>:	push   0x0                          ; push 0 (low)
   0x08049f78 <+76>:	push   eax                          ; push num1
   0x08049f79 <+77>:	call   0x8049eba <func4>            ; func4(num1, 0, 14) ; do a binary search for num1 in the range 0, 14
   0x08049f7e <+82>:	add    esp,0x10                     ; clean up stack
   0x08049f81 <+85>:	mov    DWORD PTR [ebp-0x14],eax     ; func4_result
   0x08049f84 <+88>:	mov    eax,DWORD PTR [ebp-0x14]     ; eax = func4_result
   0x08049f87 <+91>:	cmp    eax,DWORD PTR [ebp-0x10]     ; compare with 11
   0x08049f8a <+94>:	jne    0x8049f94 <phase_binary+104> ; if func4_result != 11, explode_bomb
   0x08049f8c <+96>:	mov    eax,DWORD PTR [ebp-0x1c]     ; eax = num2
   0x08049f8f <+99>:	cmp    DWORD PTR [ebp-0x10],eax     ; compare with 11
   0x08049f92 <+102>:	je     0x8049f99 <phase_binary+109> ; if num2 == 11, continue
   0x08049f94 <+104>:	call   0x8049a92 <explode_bomb>     ; else explode_bomb
   0x08049f99 <+109>:	sub    esp,0xc
   0x08049f9c <+112>:	push   DWORD PTR [ebp+0x8]
   0x08049f9f <+115>:	call   0x8049b89 <print_key>
   0x08049fa4 <+120>:	add    esp,0x10
   0x08049fa7 <+123>:	nop
   0x08049fa8 <+124>:	leave
   0x08049fa9 <+125>:	ret
```

Here is my attempt at writing equivalent C code to make it easier to see the conditional behavior
in this phase: 

```c 

int func4(int n, int left, int right) {
   int mid = left + ((right - left) + ((right - left) >> 31)) / 2;
   if (mid <= n) { // search right half
      if (mid >= n) {
         return mid; 
      }
      return func4(n, mid+1, high)
   } else { // search left half
      return mid + func4(n, low, mid-1);
   }


}

void phase_binary(char* user_input) {
   int num1; 
   int num2; 
   int num_parsed = sscanf(user_input, "%d %d", &num1, &num2); 
   if (num_parsed != 2 || num1 < 0 || num1 > 14){
      explode_bomb()
   }
   int x = 11; 
   int result = func4(num1, 0, 14); 
   if (result != 11 || num2 != 11) {
      explode_bomb(); 
   }
   print_key(); 
}
```

so looking at this, we know immediately that num2 must be 11, and the result of fun4(num1, 0, 14) must be 11.

so what value of num1 can pass into func4 to make it return 11? 

looking at func4, it is a recursive binary search function with an additional, evil quirk :/ 

instead of just returning the usual index of the target value, each time it searches in the left half of the range, 
it adds the middle index to the index of the found value.

So, if we choose 1, then we would recurse always on the left half. 

mid #1 = 7 
mid #2 = 3

7 + 3 + 1 = 11

## Exploit 

```
1 11
```
