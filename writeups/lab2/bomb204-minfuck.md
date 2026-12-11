## Description

So based on the hints and the decompiled function in ghidra, this looks to be a simple brainfuck interpreter which executes treats the user_input as brainfuck instructions. it operates on global memory that is initialized to 


"aaaaaaaaaaaaaaaa"
we have to transform it into:
"brainfuuu"

to get the flag. brainfuck we can just increment the letters and move along. to terminate the string we must do 97 decrements on the last character.
## Exploit 

```
+>+++++++++++++++++>>++++++++>+++++++++++++>+++++>++++++++++++++++++++>++++++++++++++++++++>++++++++++++++++++++>-------------------------------------------------------------------------------------------------.
```