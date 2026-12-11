set sysroot /

define hookpost-file
set sysroot /
end

define init-pwndbg
source /usr/pwndbg/gdbinit.py
set follow-fork-mode parent
end
document init-pwndbg
Initializes PwnDBG
end

set debuginfod enabled off
set history save off
set exec-wrapper env -u LINES -u COLUMNS -u _
set disassembly-flavor intel
