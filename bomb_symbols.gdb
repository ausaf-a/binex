# Comprehensive bomb function symbols for pwndbg debugging
# Based on Ghidra analysis - matches renamed functions

echo [+] Loading bomb function symbols...\n

# ===== MAIN PROGRAM FLOW =====
set $main = 0x401450
set $entry = 0x401610  
set $initialize_bomb = 0x401980
set $set_apikey = 0x402220
set $explode_bomb = 0x401a80
set $phase_defused = 0x401c50

# ===== PHASE FUNCTIONS =====
set $phase_01readfirst = 0x401e10
set $objdump_helper = 0x401ef0
set $phase_objdump = 0x401f90
set $phase_signal = 0x401fa0
set $phase_4 = 0x4020d0

# ===== SIGNAL HANDLERS =====  
set $signal_handler = 0x401700     # SIGINT handler (Ctrl+C)
set $sigtrap_handler = 0x401c60    # SIGTRAP handler for phase_signal

# ===== UTILITY FUNCTIONS =====
set $read_line = 0x401b20
set $like_strlen = 0x401810        # Custom strlen wrapper
set $like_strcmp = 0x401840        # String compare function  
set $calls_usleep = 0x4013e0       # Indirect call wrapper
set $print_key_01 = 0x401cd0       # Flag printing function

# ===== NETWORK/SUBMISSION =====
set $sendmsg = 0x4023e0
set $main_copy_bomb = 0x402290     # Network submission handler
set $checkin_output_curl = 0x402290

# ===== ANALYSIS HELPER FUNCTIONS =====
set $notify = 0x401770

# ===== IMPORTANT MEMORY LOCATIONS =====
set $input_source = 0x405130       # FILE* for input
set $phase_counter = 0x405540      # Current phase number
set $trap_counter = 0x40a560       # SIGTRAP signal counter
set $api_key_buffer = 0x40a580     # API key storage
set $lookup_table = 0x403980       # "tsernfmolauidvby" for objdump phase

# ===== CRITICAL ADDRESSES FOR SIGNAL PHASE =====
set $caesar_loop_start = 0x402000   # Start of Caesar cipher loop
set $int3_instruction = 0x40202a    # The INT3 that triggers signals
set $loop_increment = 0x40202b      # add rcx,0x1 after INT3
set $loop_compare = 0x40202f        # cmp rdi,rcx 
set $loop_branch = 0x402032         # jne back to caesar_loop_start
set $counter_check = 0x402045       # cmp DWORD PTR [rip+0x8514],0x64
set $xor_validation = 0x402075      # XOR checks for signal phase

# ===== FUNCTION NAME HELPERS =====
define show_functions
  echo ===== MAIN FLOW =====\n
  printf "main:               0x%lx\n", $main
  printf "initialize_bomb:    0x%lx\n", $initialize_bomb  
  printf "explode_bomb:       0x%lx\n", $explode_bomb
  printf "phase_defused:      0x%lx\n", $phase_defused
  echo \n===== PHASES =====\n
  printf "phase_01readfirst:  0x%lx\n", $phase_01readfirst
  printf "objdump_helper:     0x%lx\n", $objdump_helper
  printf "phase_objdump:      0x%lx\n", $phase_objdump
  printf "phase_signal:       0x%lx\n", $phase_signal
  printf "phase_4:            0x%lx\n", $phase_4
  echo \n===== SIGNAL HANDLERS =====\n
  printf "signal_handler:     0x%lx\n", $signal_handler
  printf "sigtrap_handler:    0x%lx\n", $sigtrap_handler
  echo \n===== UTILITIES =====\n
  printf "read_line:          0x%lx\n", $read_line
  printf "print_key_01:       0x%lx\n", $print_key_01
  printf "calls_usleep:       0x%lx\n", $calls_usleep
end

# ===== USEFUL BREAKPOINT SETS =====
define set_main_breakpoints
  b *$main
  b *$initialize_bomb
  b *$explode_bomb
  echo [+] Main flow breakpoints set\n
end

define set_phase_breakpoints
  b *$phase_01readfirst
  b *$objdump_helper  
  b *$phase_signal
  b *$phase_4
  echo [+] Phase breakpoints set\n
end

define set_signal_breakpoints
  b *$phase_signal
  b *$int3_instruction
  b *$sigtrap_handler
  b *$counter_check
  b *$xor_validation
  echo [+] Signal phase breakpoints set\n
end

define set_network_breakpoints
  b *$sendmsg
  b *$main_copy_bomb
  echo [+] Network submission breakpoints set\n
end

# ===== ANALYSIS HELPERS =====
define show_phase_state
  printf "Phase counter: %d\n", *(int*)$phase_counter
  printf "SIGTRAP counter: %d\n", *(int*)$trap_counter
  printf "Input source: 0x%lx\n", *(long*)$input_source
end

define show_signal_state  
  printf "RCX (buffer ptr): 0x%lx\n", $rcx
  printf "RDI (end ptr): 0x%lx\n", $rdi
  printf "Current char: 0x%02x ('%c')\n", *(char*)$rcx, *(char*)$rcx
  printf "SIGTRAP count: %d\n", *(int*)$trap_counter
  printf "Stack buffer: "
  x/16bx $rsp
end

define skip_network
  # Skip network submission to avoid point loss
  b *$sendmsg
  commands
    silent
    printf "[!] Skipping network submission (sendmsg)\n"
    return 0
  end
  b *$main_copy_bomb  
  commands
    silent
    printf "[!] Skipping network submission (main_copy_bomb)\n"
    return 0
  end
  echo [+] Network submission will be skipped\n
end

# ===== SIGNAL PHASE ANALYSIS =====
define trace_caesar_cipher
  # Set up detailed tracing of the Caesar cipher loop
  b *$caesar_loop_start
  commands
    silent
    printf "[Caesar] Processing char at 0x%lx: 0x%02x ('%c')\n", $rcx, *(unsigned char*)$rcx, *(char*)$rcx
    continue
  end
  
  b *$int3_instruction
  commands  
    silent
    printf "[Signal] INT3 hit, char transformed to: 0x%02x, count: %d\n", *(unsigned char*)$rcx, *(int*)$trap_counter
    continue
  end
  
  echo [+] Caesar cipher tracing enabled\n
end

# ===== SAFE ANALYSIS MODE =====
define safe_mode
  skip_network
  handle SIGTRAP nostop noprint pass
  echo [+] Safe analysis mode enabled - no network calls, signals pass through\n
end

# ===== INITIALIZATION =====
echo [+] Function symbols loaded successfully!\n
echo [+] Available commands:\n
echo     show_functions      - List all function addresses\n
echo     set_main_breakpoints - Break on main program flow\n  
echo     set_phase_breakpoints - Break on phase functions\n
echo     set_signal_breakpoints - Break on signal phase analysis\n
echo     set_network_breakpoints - Break on network calls\n
echo     show_phase_state    - Show current phase information\n
echo     show_signal_state   - Show signal phase state\n
echo     skip_network        - Skip network calls (safe mode)\n
echo     trace_caesar_cipher - Detailed Caesar cipher tracing\n
echo     safe_mode           - Enable safe analysis mode\n
echo \n[+] Ready for analysis! Try 'safe_mode' to start safely.\n
