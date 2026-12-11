## Description
Simple format string exploit. The flag is read into a global buffer, but the address of it is stored as a stack variable. In the vulnerable printf function (2nd call) our input string can use `%{n}$s` to read the nth argument from the stack as a string. We see from some debugging that there is a pointer to `gflag` stored as the 12th stack value when printf is called. So we can just use this with n=12 to read out the flag. 
## Exploit

```
echo '%12$s' | /home/lab05/fmtstr-digging/target
```
