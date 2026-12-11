## Description 

I used ghidra, and traced from the entry point, renaming functions. I found it useful to compared to the previous lab's bomb to rename functions appropriately. This seems to be the first phase's function: 

```c
void phase_01readfirst(void)

{
  int iVar1;
  FILE *__stream;
  __ssize_t bytesRead;
  char *__ptr;
  long in_FS_OFFSET;
  size_t lineLength;
  char *line_ptr;
  long local_20;
  
  local_20 = *(long *)(in_FS_OFFSET + 0x28);
                    /* get info about the current process */
  __stream = fopen("/proc/self/status","r");
  if (__stream == (FILE *)0x0) {
                    /* bomb explode if null. (what condition would cause this to happen?) */
    explode_bomb();
  }
  lineLength = 0;
  line_ptr = (char *)0x0;
  do {
    bytesRead = __getdelim(&line_ptr,&lineLength,L'\n',__stream);
    __ptr = line_ptr;
    if (bytesRead == -1) {
      explode_bomb();
      __ptr = line_ptr;
      break;
    }
    iVar1 = strcmp(line_ptr,"TracerPid:\t0\n");
  } while (iVar1 != 0);
  free(__ptr);
  fclose(__stream);
  __printf_chk(2,"The first flag is free! Try!\n");
  print_key_01("no gdb");
  if (local_20 == *(long *)(in_FS_OFFSET + 0x28)) {
    return;
  }
                    /* WARNING: Subroutine does not return */
  __stack_chk_fail();
}
```

As we can see, it is reading /proc/self/status and searching the output for "TracerPid:   0". If the tracerPid is not 0, implying there is a process debugging/tracing the bomb process, then it will never match this and reach the end of the file. 

## Exploit 
So this first flag is technically free, we don't have to enter anything apart from API key.
``````