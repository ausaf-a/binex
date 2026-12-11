#include <sys/syscall.h>

.intel_syntax noprefix

#define STRING  "/proc/flag"
#define STRLEN  10

.globl main
.type  main, @function

main:
  call readflag
  .string STRING

readflag: 
  mov eax,0x5 ; syscall 5 (open)
  mov ebx,esp 
  
  int    0x80
