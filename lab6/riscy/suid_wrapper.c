#include <stdlib.h>
#include <unistd.h>

int main() {
    char *argv[] = {"/home/lab06/riscy/target", NULL};
    char *envp[] = {"PATH=/bin:/usr/bin:/usr/local/bin", NULL};
    setreuid(geteuid(), geteuid());
    execve(argv[0], argv, envp);
    return 0;
}
