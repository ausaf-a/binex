int32_t (* const)() _init()
{
    if (!__gmon_start__)
        return __gmon_start__;
    
    return __gmon_start__();
}

int32_t sub_8049020()
{
    int32_t var_4 = data_804dff8;
    /* jump -> data_804dffc */
}

void __libc_start_main(int32_t (* main)(int32_t argc, char** argv, char** envp), int32_t argc, char** ubp_av, void (* init)(), void (* fini)(), void (* rtld_fini)(), void* stack_end) __noreturn
{
    /* tailcall */
    return __libc_start_main(main, argc, ubp_av, init, fini, rtld_fini, stack_end);
}

int32_t sub_8049036()
{
    /* tailcall */
    return sub_8049020(0);
}

int32_t printf(char const* format, ...)
{
    /* tailcall */
    return printf();
}

int32_t sub_8049046()
{
    /* tailcall */
    return sub_8049020(8);
}

int32_t fflush(FILE* fp)
{
    /* tailcall */
    return fflush(fp);
}

int32_t sub_8049056()
{
    /* tailcall */
    return sub_8049020(0x10);
}

char* fgets(char* buf, int32_t n, FILE* fp)
{
    /* tailcall */
    return fgets(buf, n, fp);
}

int32_t sub_8049066()
{
    /* tailcall */
    return sub_8049020(0x18);
}

int32_t fclose(FILE* fp)
{
    /* tailcall */
    return fclose(fp);
}

int32_t sub_8049076()
{
    /* tailcall */
    return sub_8049020(0x20);
}

uint32_t sleep(uint32_t seconds)
{
    /* tailcall */
    return sleep(seconds);
}

int32_t sub_8049086()
{
    /* tailcall */
    return sub_8049020(0x28);
}

FILE* popen(char const* command, char const* mode)
{
    /* tailcall */
    return popen(command, mode);
}

int32_t sub_8049096()
{
    /* tailcall */
    return sub_8049020(0x30);
}

void err(int32_t eval, char const* fmt, ...) __noreturn
{
    /* tailcall */
    return err();
}

int32_t sub_80490a6()
{
    /* tailcall */
    return sub_8049020(0x38);
}

size_t fwrite(void const* buf, size_t size, size_t count, FILE* fp)
{
    /* tailcall */
    return fwrite(buf, size, count, fp);
}

int32_t sub_80490b6()
{
    /* tailcall */
    return sub_8049020(0x40);
}

size_t fread(void* buf, size_t size, size_t count, FILE* fp)
{
    /* tailcall */
    return fread(buf, size, count, fp);
}

int32_t sub_80490c6()
{
    /* tailcall */
    return sub_8049020(0x48);
}

char* getenv(char const* name)
{
    /* tailcall */
    return getenv(name);
}

int32_t sub_80490d6()
{
    /* tailcall */
    return sub_8049020(0x50);
}

int32_t puts(char const* str)
{
    /* tailcall */
    return puts(str);
}

int32_t sub_80490e6()
{
    /* tailcall */
    return sub_8049020(0x58);
}

__sighandler_t __sysv_signal(int32_t sig, __sighandler_t handler)
{
    /* tailcall */
    return __sysv_signal(sig, handler);
}

int32_t sub_80490f6()
{
    /* tailcall */
    return sub_8049020(0x60);
}

void exit(int32_t status) __noreturn
{
    /* tailcall */
    return exit(status);
}

int32_t sub_8049106()
{
    /* tailcall */
    return sub_8049020(0x68);
}

int32_t pclose(FILE* fp)
{
    /* tailcall */
    return pclose(fp);
}

int32_t sub_8049116()
{
    /* tailcall */
    return sub_8049020(0x70);
}

int32_t feof(FILE* fp)
{
    /* tailcall */
    return feof(fp);
}

int32_t sub_8049126()
{
    /* tailcall */
    return sub_8049020(0x78);
}

char* strchr(char const* arg1, int32_t arg2)
{
    /* tailcall */
    return strchr(arg1, arg2);
}

int32_t sub_8049136()
{
    /* tailcall */
    return sub_8049020(0x80);
}

size_t strlen(char const* arg1)
{
    /* tailcall */
    return strlen(arg1);
}

int32_t sub_8049146()
{
    /* tailcall */
    return sub_8049020(0x88);
}

int32_t __isoc99_sscanf(char const* s, char const* format, ...)
{
    /* tailcall */
    return __isoc99_sscanf();
}

int32_t sub_8049156()
{
    /* tailcall */
    return sub_8049020(0x90);
}

FILE* fopen(char const* filename, char const* mode)
{
    /* tailcall */
    return fopen(filename, mode);
}

int32_t sub_8049166()
{
    /* tailcall */
    return sub_8049020(0x98);
}

int32_t memset(void* arg1, int32_t arg2, size_t arg3)
{
    /* tailcall */
    return memset(arg1, arg2, arg3);
}

int32_t sub_8049176()
{
    /* tailcall */
    return sub_8049020(0xa0);
}

int32_t snprintf(char* s, size_t maxlen, char const* format, ...)
{
    /* tailcall */
    return snprintf();
}

int32_t sub_8049186()
{
    /* tailcall */
    return sub_8049020(0xa8);
}

int32_t putchar(int32_t c)
{
    /* tailcall */
    return putchar(c);
}

int32_t sub_8049196()
{
    /* tailcall */
    return sub_8049020(0xb0);
}

int32_t sprintf(char* s, char const* format, ...)
{
    /* tailcall */
    return sprintf();
}

int32_t sub_80491a6()
{
    /* tailcall */
    return sub_8049020(0xb8);
}

int32_t atoi(char const* nptr)
{
    /* tailcall */
    return atoi(nptr);
}

int32_t sub_80491b6()
{
    /* tailcall */
    return sub_8049020(0xc0);
}

int32_t fputs(char const* str, FILE* fp)
{
    /* tailcall */
    return fputs(str, fp);
}

int32_t sub_80491c6()
{
    /* tailcall */
    return sub_8049020(0xc8);
}

uint16_t** __ctype_b_loc()
{
    /* tailcall */
    return __ctype_b_loc();
}

int32_t sub_80491d6()
{
    /* tailcall */
    return sub_8049020(0xd0);
}

void __convention("regparm") _start(int32_t arg1, void (* arg2)()) __noreturn
{
    int32_t stack_end = arg1;
    void ubp_av;
    __libc_start_main(__wrap_main, __return_addr, &ubp_av, nullptr, nullptr, arg2, &stack_end);
    /* no return */
}

int32_t sub_8049209() __pure
{
    return;
}

int32_t __wrap_main(int32_t argc, char** argv, char** envp)
{
    /* tailcall */
    return main(argc, argv);
}

int32_t _dl_relocate_static_pie() __pure
{
    return;
}

int32_t __x86.get_pc_thunk.bx() __pure
{
    return;
}

uint32_t* const* deregister_tm_clones()
{
    return &__TMC_END__;
}

int32_t register_tm_clones()
{
    return 0;
}

void __do_global_dtors_aux()
{
    if (completed.0)
        return;
    
    deregister_tm_clones();
    completed.0 = 1;
}

int32_t frame_dummy()
{
    /* tailcall */
    return register_tm_clones();
}

int main(int argc, char** argv)
{
    void* const __return_addr_1 = __return_addr;
    int* var_10 = &argc;
    
    if (argc != 1)
    {
        if (argc != 2)
        {
            printf("Usage: %s [<input_file>]\n", *argv);
            exit(8);
            /* no return */
        }
        
        infile = fopen(argv[1], "r");
        
        if (!infile)
        {
            printf("%s: Error: Couldn't open %s\n", *argv, argv[1]);
            exit(8);
            /* no return */
        }
    }
    else
        infile = stdin;
    
    set_apikey();
    initialize_bomb();
    puts("                                                             \n          ,--.!,   ____                  "
    "_     _       _     \n       __/   -*-  | __ )  ___  _ __ ___ | |__ | | __ _| |__  \n     ,"
    "d08b.  '|`  |  _ \ / _ \| '_ ` _ \| '_ \| |/ _` | '_ \ \n    0088MM        | |_) | (_) | | | | "
    "| | |_) | | (_| | |_) |\n     `");
    puts("Welcome to my fiendish little bomb. You have N? phases with");
    puts("which to blow yourself up. See you alive!");
    cur_phase += 1;
    printf("(hint: %s)\n> ", "seriously, security question?");
    phase_strcmp(read_line());
    phase_defused();
    puts("Phase 1 defused. How about the next one?");
    cur_phase += 1;
    printf("(hint: %s)\n> ", "rock? paper? scissors?");
    phase_funcall(read_line());
    phase_defused();
    puts("Got it. Here is the next phase!");
    cur_phase += 1;
    printf("(hint: %s)\n> ", "password");
    phase_password(read_line());
    phase_defused();
    puts("Yes, don't trust anyone. Let's move.");
    cur_phase += 1;
    printf("(hint: %s)\n> ", "quick");
    phase_quick(read_line());
    phase_defused();
    puts("That's number 3. Keep going!");
    cur_phase += 1;
    printf("(hint: %s)\n> ", "jump");
    phase_jump(read_line());
    phase_defused();
    puts("Halfway there!");
    cur_phase += 1;
    printf("(hint: %s)\n> ", "binary");
    phase_binary(read_line());
    phase_defused();
    puts("So you got that one.  Try this one.");
    cur_phase += 1;
    printf("(hint: %s)\n> ", "array");
    phase_array(read_line());
    phase_defused();
    puts("Good work!  On to the next...");
    cur_phase += 1;
    printf("(hint: %s)\n> ", "list");
    phase_list(read_line());
    phase_defused();
    puts("You've defused the bomb, but need to find the flag!");
    cur_phase += 1;
    printf("(hint: %s)\n> ", "raspberry");
    phase_pi(read_line());
    phase_defused();
    puts("Congratulations! Please submit this final flag to get points:\n   https://tc.gtisc.gatech."
    "edu:5006");
    return 0;
}

void sig_handler() __noreturn
{
    puts("So you think you can stop the bomb with ctrl-c, do you?");
    sleep(3);
    printf("Well...");
    fflush(stdout);
    sleep(1);
    puts("OK. :-)");
    exit(0x10);
    /* no return */
}

int32_t read_six_numbers(char* arg1, int32_t arg2)
{
    int32_t result = __isoc99_sscanf(arg1, "%d %d %d %d %d %d", arg2, arg2 + 4, arg2 + 8, 
        arg2 + 0xc, arg2 + 0x10, arg2 + 0x14);
    
    if (result > 5)
        return result;
    
    explode_bomb();
    /* no return */
}

int32_t string_length(char* arg1)
{
    char* var_c = arg1;
    int32_t result = 0;
    
    while (*var_c)
    {
        var_c = &var_c[1];
        result += 1;
    }
    
    return result;
}

int32_t strings_not_equal(char* arg1, char* arg2)
{
    if (string_length(arg1) != string_length(arg2))
        return 1;
    
    char* var_c_1 = arg1;
    char* var_10_1 = arg2;
    
    while (true)
    {
        if (!*var_c_1)
            return 0;
        
        if (*var_c_1 != *var_10_1)
            break;
        
        var_c_1 = &var_c_1[1];
        var_10_1 = &var_10_1[1];
    }
    
    return 1;
}

int32_t strings_equal(char* arg1, char* arg2)
{
    if (string_length(arg1) == string_length(arg2))
        return 0;
    
    char* var_c_1 = arg1;
    char* var_10_1 = arg2;
    
    while (true)
    {
        if (!*var_c_1)
            return 1;
        
        if (*var_c_1 != *var_10_1)
            break;
        
        var_c_1 = &var_c_1[1];
        var_10_1 = &var_10_1[1];
    }
    
    return 1;
}

int32_t initialize_bomb()
{
    __sysv_signal(2, sig_handler);
    return checkin("init bomb");
}

int32_t blank_line(char* arg1)
{
    char* eax_2;
    uint16_t* ecx_1;
    
    do
    {
        if (!*arg1)
            return 1;
        
        ecx_1 = *__ctype_b_loc();
        eax_2 = arg1;
        arg1 = &eax_2[1];
    } while (ecx_1[*eax_2] & 0x2000);
    return 0;
}

char* skip()
{
    char* result;
    int32_t i;
    
    do
    {
        result = fgets(num_input_strings * 0x50 + &input_strings, 0x50, infile);
        
        if (!result)
            break;
        
        i = blank_line(result);
    } while (i);
    return result;
}

void* read_line()
{
    if (!skip())
    {
        if (infile == stdin)
        {
            puts("Error: Premature EOF on stdin");
            exit(8);
            /* no return */
        }
        
        if (getenv("GRADE_BOMB"))
        {
            exit(0);
            /* no return */
        }
        
        infile = stdin;
        
        if (!skip())
        {
            puts("Error: Premature EOF on stdin");
            exit(0);
            /* no return */
        }
    }
    
    size_t eax_8 = strlen(num_input_strings * 0x50 + &input_strings);
    
    if (eax_8 <= 0x4e)
    {
        *(num_input_strings * 0x50 + eax_8 - 1 + &input_strings) = 0;
        uint32_t num_input_strings_2 = num_input_strings;
        num_input_strings = num_input_strings_2 + 1;
        return num_input_strings_2 * 0x50 + &input_strings;
    }
    
    puts("Error: Input line too long");
    uint32_t num_input_strings_1 = num_input_strings;
    num_input_strings = num_input_strings_1 + 1;
    __builtin_strcpy(num_input_strings_1 * 0x50 + &input_strings, "***truncated***");
    explode_bomb();
    /* no return */
}

int32_t notify(int32_t arg1)
{
    void* const ecx;
    
    ecx = !arg1 ? "exploded" : "defused";
    
    char s[0x408];
    snprintf(&s, 0x400, "%s:phase%d:%s", ecx, cur_phase, 
        (num_input_strings - 1) * 0x50 + &input_strings);
    return checkin(&s);
}

void explode_bomb() __noreturn
{
    printf("\n%s\n", 
        "                                                         \n                     __,-~~/~    "
    "`---.                   \n                   _/_,---(      ,    )                  \n               "
    "__ /        <    /   )  \___              \n- ------===;;;'====------------------===;;;===----- "
    "-  - \n                 \/  ~'~'~'~'~'~\~'~)~'/                 \n            ");
    puts("BOOM!! The bomb has blown up.");
    notify(0);
    puts("Your instructor has been notified.");
    exit(8);
    /* no return */
}

int32_t phase_defused()
{
    notify(1);
    int32_t cur_phase_1 = cur_phase;
    
    if (cur_phase_1 == 8)
    {
        cur_phase += 1;
        void var_68;
        void var_64;
        void var_60;
        cur_phase_1 = __isoc99_sscanf(0x804e7b0, "%d %d %s", &var_64, &var_68, &var_60);
        
        if (cur_phase_1 == 3)
        {
            cur_phase_1 = strings_not_equal(&var_60, "OpenSesame!");
            
            if (!cur_phase_1)
            {
                puts("Curses, you've found the secret phase!");
                puts("But finding it and solving it are quite different...");
                secret_phase();
                return notify(1);
            }
        }
    }
    
    return cur_phase_1;
}

int32_t print_key(char* arg1)
{
    if (!strchr(arg1, 0x22) && !strchr(arg1, 0x27))
    {
        char var_814[0x800];
        snprintf(&var_814, 0x800, "{"apikey": "%s", "log": "%s"}", &apikey, arg1);
        FILE* fp = fopen("/proc/flag", "r+");
        
        if (!fp)
        {
            err(1, "Please insert your kflag.ko to get the flag!");
            /* no return */
        }
        
        fputs(&var_814, fp);
        puts("This is your flag:\n");
        size_t i;
        
        do
        {
            char buf[0x400];
            i = fread(&buf, 1, 0x3ff, fp);
            buf[i] = 0;
            printf("%s", &buf);
        } while (i > 0x3fe);
        putchar(0xa);
        return fclose(fp);
    }
    
    err(1, "Log should not contain ' or "");
    /* no return */
}

int32_t phase_strcmp(char* arg1)
{
    if (!strings_not_equal(arg1, 
            "What were the last four digits of your childhood telephone number?"))
        return print_key(arg1);
    
    explode_bomb();
    /* no return */
}

int32_t func_game(char* arg1, int32_t arg2, int32_t arg3, int32_t arg4)
{
    int32_t var_1c = arg3;
    int32_t var_18 = arg2;
    int32_t var_14 = arg4;
    int32_t i;
    
    for (i = 0; i <= 2; i += 1)
    {
        if (!strings_not_equal((&var_1c)[i], arg1))
            break;
    }
    
    if (i == 2)
        return print_key(arg1);
    
    explode_bomb();
    /* no return */
}

int32_t phase_funcall(char* arg1)
{
    return func_game(arg1, "rock", "paper", "scissors");
}

int32_t phase_password(char* arg1)
{
    if (strings_equal(arg1, gmsg))
        return print_key(arg1);
    
    explode_bomb();
    /* no return */
}

int32_t phase_quick(char* arg1)
{
    int32_t var_28[0x6];
    read_six_numbers(arg1, &var_28);
    
    if (var_28[0] < 0)
    {
        explode_bomb();
        /* no return */
    }
    
    int32_t var_10 = 1;
    
    while (true)
    {
        if (var_10 > 5)
            return print_key(arg1);
        
        if (var_28[var_10] != var_10 + var_28[var_10 - 1])
            break;
        
        var_10 += 1;
    }
    
    explode_bomb();
    /* no return */
}

int32_t phase_jump(char* arg1)
{
    int32_t var_10 = 0;
    int32_t var_14 = 0;
    int32_t var_1c;
    int32_t var_18;
    
    if (__isoc99_sscanf(arg1, "%d %d", &var_18, &var_1c) <= 1)
    {
        explode_bomb();
        /* no return */
    }
    
    int32_t eax_1 = var_18;
    
    if (eax_1 > 7)
    {
        explode_bomb();
        /* no return */
    }
    
    int32_t var_10_1;
    
    switch (eax_1)
    {
        case 0:
        {
            var_10_1 = 0x25b;
            break;
        }
        case 1:
        {
            var_10_1 = 0x232;
            break;
        }
        case 2:
        {
            var_10_1 = 0x282;
            break;
        }
        case 3:
        {
            var_10_1 = 0x16c;
            break;
        }
        case 4:
        {
            var_10_1 = 0x2af;
            break;
        }
        case 5:
        {
            var_10_1 = 0x2c8;
            break;
        }
        case 6:
        {
            var_10_1 = 0x146;
            break;
        }
        case 7:
        {
            var_10_1 = 0x327;
            break;
        }
    }
    
    if (var_10_1 == var_1c)
        return print_key(arg1);
    
    explode_bomb();
    /* no return */
}

int32_t func4(int32_t arg1, int32_t arg2, int32_t arg3)
{
    int32_t eax_1 = arg3 - arg2;
    int32_t result = arg2 + ((eax_1 + (eax_1 >> 0x1f)) >> 1);
    
    if (result > arg1)
        return func4(arg1, arg2, result - 1) + result;
    
    if (result >= arg1)
        return result;
    
    return func4(arg1, result + 1, arg3) + result;
}

int32_t phase_binary(char* arg1)
{
    int32_t var_20;
    int32_t var_1c;
    
    if (__isoc99_sscanf(arg1, "%d %d", &var_1c, &var_20) != 2 || var_1c < 0 || var_1c > 0xe)
    {
        explode_bomb();
        /* no return */
    }
    
    int32_t var_14 = 0xb;
    
    if (func4(var_1c, 0, 0xe) == var_14 && var_14 == var_20)
        return print_key(arg1);
    
    explode_bomb();
    /* no return */
}

int32_t phase_array(char* arg1)
{
    int32_t var_20;
    int32_t i;
    
    if (__isoc99_sscanf(arg1, "%d %d", &i, &var_20) <= 1)
    {
        explode_bomb();
        /* no return */
    }
    
    i &= 0xf;
    int32_t var_10 = 0;
    int32_t var_14 = 0;
    
    while (i != 0xf)
    {
        var_10 += 1;
        i = *((i << 2) + &array.0);
        var_14 += i;
    }
    
    if (var_10 == 0xf && var_14 == var_20)
        return print_key(arg1);
    
    explode_bomb();
    /* no return */
}

int32_t phase_list(char* arg1)
{
    void* var_1c = &node1;
    int32_t var_34[0x6];
    read_six_numbers(arg1, &var_34);
    
    for (int32_t i = 0; i <= 5; i += 1)
    {
        if (var_34[i] <= 0 || var_34[i] > 6)
        {
            explode_bomb();
            /* no return */
        }
        
        for (int32_t j = i + 1; j <= 5; j += 1)
        {
            if (var_34[i] == var_34[j])
            {
                explode_bomb();
                /* no return */
            }
        }
    }
    
    int32_t var_4c[0x6];
    
    for (int32_t i_1 = 0; i_1 <= 5; i_1 += 1)
    {
        void* var_10_1 = var_1c;
        
        for (int32_t j_1 = 1; j_1 < var_34[i_1]; j_1 += 1)
            var_10_1 = *(var_10_1 + 8);
        
        var_4c[i_1] = var_10_1;
    }
    
    int32_t* eax_16 = var_4c[0];
    int32_t* var_10_2 = eax_16;
    
    for (int32_t i_2 = 1; i_2 <= 5; i_2 += 1)
    {
        var_10_2[2] = var_4c[i_2];
        var_10_2 = var_10_2[2];
    }
    
    var_10_2[2] = 0;
    int32_t* var_10_3 = eax_16;
    int32_t var_14 = 0;
    
    while (true)
    {
        if (var_14 > 4)
            return print_key(arg1);
        
        if (*var_10_3 > *var_10_3[2])
            break;
        
        var_10_3 = var_10_3[2];
        var_14 += 1;
    }
    
    explode_bomb();
    /* no return */
}

int32_t fun7(int32_t* arg1, int32_t arg2)
{
    if (!arg1)
        return 0xffffffff;
    
    if (arg2 < *arg1)
        return fun7(arg1[1], arg2) * 2;
    
    if (arg2 == *arg1)
        return 0;
    
    return fun7(arg1[2], arg2) * 2 + 1;
}

int32_t secret_phase()
{
    void* nptr = read_line();
    int32_t eax = atoi(nptr);
    
    if (eax <= 0 || eax > 0x3e9)
    {
        explode_bomb();
        /* no return */
    }
    
    if (fun7(&n1, eax) != 5)
    {
        explode_bomb();
        /* no return */
    }
    
    puts("Wow! You've defused the secret stage!");
    print_key(nptr);
    return phase_defused();
}

void compute_pi(char* arg1, int32_t arg2)
{
    int32_t var_1004;
    int32_t var_1004_1 = var_1004;
    int32_t var_2004;
    int32_t var_2004_1 = var_2004;
    int32_t var_1c = 0;
    int32_t var_2be4[0x2f8];
    
    for (int32_t i = 0; i <= 0xaef; i += 1)
        var_2be4[i] = 0x7d0;
    
    for (int32_t i_1 = 0xaf0; i_1 > 0; i_1 -= 0xe)
    {
        int32_t var_18_1 = 0;
        int32_t i_2 = i_1;
        int32_t temp0_1;
        
        while (true)
        {
            int32_t var_18_2 = var_18_1 + var_2be4[i_2] * 0x2710;
            var_2be4[i_2] = var_18_2 % (i_2 * 2 - 1);
            temp0_1 = var_18_2 / (i_2 * 2 - 1);
            i_2 -= 1;
            
            if (!i_2)
                break;
            
            var_18_1 = temp0_1 * i_2;
        }
        
        arg1 = &arg1[sprintf(arg1, "%.4d", var_1c + temp0_1 / 0x2710)];
        var_1c = temp0_1 % 0x2710;
        arg2 -= 4;
        
        if (arg2 <= 0)
            break;
    }
}

int32_t phase_pi(char* arg1)
{
    char var_40f[0x3ff];
    compute_pi(&var_40f, 0x28);
    char var_410 = 0x33;
    var_40f[0] = 0x2e;
    
    if (string_length(arg1) != 0x29)
    {
        explode_bomb();
        /* no return */
    }
    
    int32_t var_10 = 0;
    
    while (true)
    {
        if (var_10 > 0x28)
            return print_key(arg1);
        
        if ((&var_410)[var_10] != arg1[var_10])
            break;
        
        var_10 += 1;
    }
    
    explode_bomb();
    /* no return */
}

size_t set_apikey()
{
    printf("Enter your api-key: ");
    fgets(&apikey, 0x400, infile);
    size_t result = strlen(&apikey);
    size_t result_1 = result;
    
    if (result_1 > 0)
    {
        result = *(result_1 + 0x804ecdf);
        
        if (result == 0xa)
        {
            result = result_1 - 1;
            *(result + &apikey) = 0;
        }
    }
    
    return result;
}

int32_t checkin_output(char* arg1)
{
    int32_t var_1008;
    int32_t var_1008_1 = var_1008;
    
    if (strchr(arg1, 0x22))
    {
        err(1, "Log should not contain '"'");
        /* no return */
    }
    
    void* const var_1014_1 = "https://tc.gtisc.gatech.edu:5006";
    void* var_101c = &apikey;
    char* format = "curl -s -f -F key=%s -F log="%s" %s/checkin/lab01/bomb1";
    size_t maxlen = 0x800;
    char var_824[0x800];
    snprintf(&var_824, maxlen, format, var_101c, arg1, var_1014_1);
    
    if (strlen(&var_824) == 0x7ff)
    {
        err(1, "Too long log entry: %s", arg1);
        /* no return */
    }
    
    FILE* fp = popen(&var_824, "r");
    
    if (!fp)
    {
        err(1, "Failed to open a pipe");
        /* no return */
    }
    
    memset(&maxlen, 0, 0x800);
    size_t* buf = &maxlen;
    int32_t var_24 = 0x800;
    int32_t n = 0x800;
    
    while (!feof(fp))
    {
        if (fgets(buf, n, fp))
        {
            buf = strlen(&maxlen) + &maxlen;
            n = var_24 - strlen(&maxlen);
        }
    }
    
    pclose(fp);
    char result = maxlen;
    
    if (result)
        return result;
    
    fwrite("Failed to checkin to the submission server!\n", 1, 0x2c, __TMC_END__);
    exit(1);
    /* no return */
}

int32_t checkin(char* arg1)
{
    if (!strchr(arg1, 0x22) && !strchr(arg1, 0x27))
        return checkin_output(arg1);
    
    err(1, "Log should not contain ' or "");
    /* no return */
}

int32_t _fini()
{
    return;
}

