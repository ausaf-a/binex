## Description
The first 3 questions can be answered with the output of `nm -n target | grep ` if we just grep for the variable/function names. 

I noticed that each part comes from different mapping segments each time. 
1. global_var is in a rw only section, 
2. global_var_ro is in a r-- section since it is read only. 
3. print_key is in a r-x section since it is a function,
4. Then we need to find the local var in the memory dump. I saw in ghidra that there was a variable assigned to 0x12c (300), then its address being compared with the value parsed from the response. 
I noticed its offset, so we are able to find it by looking at the stack dump and getting the start address. 
5. Now, we get the opportunity to view some memory. If we choose an address that is towards the very bottom of the stack (stack end addr - 512 bytes), then we can leak enough memory to see the PATH environment var. Then we just have to find the right offset to get the start of the actual value. 

## Exploit

```
./target
> Here is your mapping information:
00400000-00401000 r--p 00000000 103:01 601750                            /home/lab02/env/target
00401000-00402000 r-xp 00001000 103:01 601750                            /home/lab02/env/target
00402000-00403000 r--p 00002000 103:01 601750                            /home/lab02/env/target
00403000-00404000 r--p 00002000 103:01 601750                            /home/lab02/env/target
00404000-00405000 rw-p 00003000 103:01 601750                            /home/lab02/env/target
2c631000-2c652000 rw-p 00000000 00:00 0                                  [heap]
71cfa7a00000-71cfa7a28000 r--p 00000000 103:01 33850                     /lib/x86_64-linux-gnu/libc.so.6
71cfa7a28000-71cfa7bb0000 r-xp 00028000 103:01 33850                     /lib/x86_64-linux-gnu/libc.so.6
71cfa7bb0000-71cfa7bff000 r--p 001b0000 103:01 33850                     /lib/x86_64-linux-gnu/libc.so.6
71cfa7bff000-71cfa7c03000 r--p 001fe000 103:01 33850                     /lib/x86_64-linux-gnu/libc.so.6
71cfa7c03000-71cfa7c05000 rw-p 00202000 103:01 33850                     /lib/x86_64-linux-gnu/libc.so.6
71cfa7c05000-71cfa7c12000 rw-p 00000000 00:00 0 
71cfa7cb9000-71cfa7cbc000 rw-p 00000000 00:00 0 
71cfa7cc7000-71cfa7cc9000 rw-p 00000000 00:00 0 
71cfa7cc9000-71cfa7ccb000 r--p 00000000 00:00 0                          [vvar]
71cfa7ccb000-71cfa7ccd000 r--p 00000000 00:00 0                          [vvar_vclock]
71cfa7ccd000-71cfa7ccf000 r-xp 00000000 00:00 0                          [vdso]
71cfa7ccf000-71cfa7cd0000 r--p 00000000 103:01 33847                     /lib/x86_64-linux-gnu/ld-linux-x86-64.so.2
71cfa7cd0000-71cfa7cfb000 r-xp 00001000 103:01 33847                     /lib/x86_64-linux-gnu/ld-linux-x86-64.so.2
71cfa7cfb000-71cfa7d05000 r--p 0002c000 103:01 33847                     /lib/x86_64-linux-gnu/ld-linux-x86-64.so.2
71cfa7d05000-71cfa7d07000 r--p 00036000 103:01 33847                     /lib/x86_64-linux-gnu/ld-linux-x86-64.so.2
71cfa7d07000-71cfa7d09000 rw-p 00038000 103:01 33847                     /lib/x86_64-linux-gnu/ld-linux-x86-64.so.2
7fff0f257000-7fff0f278000 rwxp 00000000 00:00 0                          [stack]
ffffffffff600000-ffffffffff601000 --xp 00000000 00:00 0                  [vsyscall]

 Q: What's the address of global_var? (e.g., 0xdeadbeef)
0x404078

 Q: What's the address of global_var_ro? (e.g., 0xdeadbeef)
0x402008

 Q: What's the address of print_key()? (e.g., 0xdeadbeef)
0x4012b6
> Here is your stack:

> Here is your memory dump:
0x00007fff0f275b40: 0x00007fff0f275b70, p['.....
0x00007fff0f275b48: 0x00000000004016a0, ..@.....
0x00007fff0f275b50: 0x00007fff0f275c98, .\'.....
0x00007fff0f275b58: 0x00000001a7cefaf0, ........
0x00007fff0f275b60: 0x0000012c0f275c50, P\'.,...
0x00007fff0f275b68: 0x00000000004012b6, ..@.....
0x00007fff0f275b70: 0x00007fff0f275c10, .\'.....
0x00007fff0f275b78: 0x000071cfa7a2a1ca, .....q..
0x00007fff0f275b80: 0x00007fff0f275bc0, .['.....
0x00007fff0f275b88: 0x00007fff0f275c98, .\'.....
0x00007fff0f275b90: 0x0000000100400040, @.@.....
0x00007fff0f275b98: 0x0000000000401597, ..@.....
0x00007fff0f275ba0: 0x00007fff0f275c98, .\'.....
0x00007fff0f275ba8: 0x5367164f452cc321, !.,EO.gS
0x00007fff0f275bb0: 0x0000000000000001, ........
0x00007fff0f275bb8: 0x0000000000000000, ........
0x00007fff0f275bc0: 0x0000000000403e00, .>@.....
0x00007fff0f275bc8: 0x000071cfa7d07000, .p...q..
0x00007fff0f275bd0: 0x5367164f4a0cc321, !..JO.gS
0x00007fff0f275bd8: 0x4f064744be0ec321, !...DG.O
0x00007fff0f275be0: 0x00007fff00000000, ........
0x00007fff0f275be8: 0x0000000000000000, ........
0x00007fff0f275bf0: 0x0000000000000000, ........
0x00007fff0f275bf8: 0x0000000000000001, ........
0x00007fff0f275c00: 0x00007fff0f275c90, .\'.....

 Q: What's the address of local_var? (e.g., 0xdeadbeef)
0x00007fff0f275b64

> Which memory region do you want to see??
0x7fff0f277e00

> How many bytes?
512

> Here is your memory dump:
0x00007fff0f277e00: 0x6a65722e2a3a3039, 90:*.rej
0x00007fff0f277e08: 0x2a3a30393b30303d, =00;90:*
0x00007fff0f277e10: 0x3d77656e6d70722e, .rpmnew=
0x00007fff0f277e18: 0x2e2a3a30393b3030, 00;90:*.
0x00007fff0f277e20: 0x3d6769726f6d7072, rpmorig=
0x00007fff0f277e28: 0x2e2a3a30393b3030, 00;90:*.
0x00007fff0f277e30: 0x3d657661736d7072, rpmsave=
0x00007fff0f277e38: 0x2e2a3a30393b3030, 00;90:*.
0x00007fff0f277e40: 0x393b30303d707773, swp=00;9
0x00007fff0f277e48: 0x3d706d742e2a3a30, 0:*.tmp=
0x00007fff0f277e50: 0x2e2a3a30393b3030, 00;90:*.
0x00007fff0f277e58: 0x747369642d666375, ucf-dist
0x00007fff0f277e60: 0x2a3a30393b30303d, =00;90:*
0x00007fff0f277e68: 0x77656e2d6663752e, .ucf-new
0x00007fff0f277e70: 0x2a3a30393b30303d, =00;90:*
0x00007fff0f277e78: 0x646c6f2d6663752e, .ucf-old
0x00007fff0f277e80: 0x003a30393b30303d, =00;90:.
0x00007fff0f277e88: 0x2f3d524944504d54, TMPDIR=/
0x00007fff0f277e90: 0x006d68732f766564, dev/shm.
0x00007fff0f277e98: 0x534f4c435353454c, LESSCLOS
0x00007fff0f277ea0: 0x622f7273752f3d45, E=/usr/b
0x00007fff0f277ea8: 0x707373656c2f6e69, in/lessp
0x00007fff0f277eb0: 0x2520732520657069, ipe %s %
0x00007fff0f277eb8: 0x45535f4744580073, s.XDG_SE
0x00007fff0f277ec0: 0x4c435f4e4f495353, SSION_CL
0x00007fff0f277ec8: 0x726573753d535341, ASS=user
0x00007fff0f277ed0: 0x74783d4d52455400, .TERM=xt
0x00007fff0f277ed8: 0x633635322d6d7265, erm-256c
0x00007fff0f277ee0: 0x53454c00726f6c6f, olor.LES
0x00007fff0f277ee8: 0x207c3d4e45504f53, SOPEN=| 
0x00007fff0f277ef0: 0x6e69622f7273752f, /usr/bin
0x00007fff0f277ef8: 0x7069707373656c2f, /lesspip
0x00007fff0f277f00: 0x4553550073252065, e %s.USE
0x00007fff0f277f08: 0x00323062616c3d52, R=lab02.
0x00007fff0f277f10: 0x65642f3d504d4554, TEMP=/de
0x00007fff0f277f18: 0x4853006d68732f76, v/shm.SH
0x00007fff0f277f20: 0x4d5400313d4c564c, LVL=1.TM
0x00007fff0f277f28: 0x732f7665642f3d50, P=/dev/s
0x00007fff0f277f30: 0x3d48544150006d68, hm.PATH=
0x00007fff0f277f38: 0x636f6c2f7273752f, /usr/loc
0x00007fff0f277f40: 0x3a6e6962732f6c61, al/sbin:
0x00007fff0f277f48: 0x636f6c2f7273752f, /usr/loc
0x00007fff0f277f50: 0x2f3a6e69622f6c61, al/bin:/
0x00007fff0f277f58: 0x6e6962732f727375, usr/sbin
0x00007fff0f277f60: 0x69622f7273752f3a, :/usr/bi
0x00007fff0f277f68: 0x3a6e6962732f3a6e, n:/sbin:
0x00007fff0f277f70: 0x73752f3a6e69622f, /bin:/us
0x00007fff0f277f78: 0x3a73656d61672f72, r/games:
0x00007fff0f277f80: 0x636f6c2f7273752f, /usr/loc
0x00007fff0f277f88: 0x73656d61672f6c61, al/games
0x00007fff0f277f90: 0x622f70616e732f3a, :/snap/b
0x00007fff0f277f98: 0x5f53554244006e69, in.DBUS_
0x00007fff0f277fa0: 0x5f4e4f4953534553, SESSION_
0x00007fff0f277fa8: 0x524444415f535542, BUS_ADDR
0x00007fff0f277fb0: 0x78696e753d535345, ESS=unix
0x00007fff0f277fb8: 0x722f3d687461703a, :path=/r
0x00007fff0f277fc0: 0x2f726573752f6e75, un/user/
0x00007fff0f277fc8: 0x7375622f32303031, 1002/bus
0x00007fff0f277fd0: 0x7261742f2e3d5f00, ._=./tar
0x00007fff0f277fd8: 0x50444c4f00746567, get.OLDP
0x00007fff0f277fe0: 0x656d6f682f3d4457, WD=/home
0x00007fff0f277fe8: 0x2e00323062616c2f, /lab02..
0x00007fff0f277ff0: 0x007465677261742f, /target.
0x00007fff0f277ff8: 0x0000000000000000, ........

 Q: What's the address of PATH env var? (enter where the value starts)  (e.g., 0xdeadbeef)
0x00007fff0f277f38
```
