#include <stdio.h>
#include <string.h>
#include <err.h>
#include <stdlib.h>

#include <sys/mman.h>

char buf[2048];

int main()
{
  /* to avoid NX policy on read/exec in kernel
     ref. https://github.com/Gallopsled/pwntools/issues/2181
*/
  mprotect((void *)((unsigned int)buf & ~0xfff), 4096,
           PROT_EXEC | PROT_READ | PROT_WRITE);
  if (!fgets(buf, sizeof(buf), stdin))
    err(1, "Too long input");

  // a few info for debugging
  printf("> length: %d\n", (int)strlen(buf));
  for (int i = 0; i < strlen(buf); i += 1) {
    if (i % 16 == 0)
      printf("> %04X: ", i);
    printf("%02X ", (unsigned char)buf[i]);
    if (i % 16 == 15)
      printf("\n");
  }
  printf("\n");

  (*(void (*)()) buf)();
}
