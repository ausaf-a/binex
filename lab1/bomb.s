; Function main
; Defined at bomb.c

; set the api key 
set_apikey:
   0x0804a405 <+0>:	push   ebp
   0x0804a406 <+1>:	mov    ebp,esp
   0x0804a408 <+3>:	sub    esp,0x18
   0x0804a40b <+6>:	sub    esp,0xc
   0x0804a40e <+9>:	push   0x804b9d0
   0x0804a413 <+14>:	call   0x8049040 <printf@plt>
   0x0804a418 <+19>:	add    esp,0x10
   0x0804a41b <+22>:	mov    eax,ds:0x804e60c
   0x0804a420 <+27>:	sub    esp,0x4
   0x0804a423 <+30>:	push   eax
   0x0804a424 <+31>:	push   0x400
   0x0804a429 <+36>:	push   0x804ece0
   0x0804a42e <+41>:	call   0x8049060 <fgets@plt>
   0x0804a433 <+46>:	add    esp,0x10
   0x0804a436 <+49>:	sub    esp,0xc
   0x0804a439 <+52>:	push   0x804ece0
   0x0804a43e <+57>:	call   0x8049140 <strlen@plt>
   0x0804a443 <+62>:	add    esp,0x10
   0x0804a446 <+65>:	mov    DWORD PTR [ebp-0xc],eax
   0x0804a449 <+68>:	cmp    DWORD PTR [ebp-0xc],0x0
   0x0804a44d <+72>:	jle    0x804a46d <set_apikey+104>
   0x0804a44f <+74>:	mov    eax,DWORD PTR [ebp-0xc]
   0x0804a452 <+77>:	sub    eax,0x1
   0x0804a455 <+80>:	movzx  eax,BYTE PTR [eax+0x804ece0]
   0x0804a45c <+87>:	cmp    al,0xa
   0x0804a45e <+89>:	jne    0x804a46d <set_apikey+104>
   0x0804a460 <+91>:	mov    eax,DWORD PTR [ebp-0xc]
   0x0804a463 <+94>:	sub    eax,0x1
   0x0804a466 <+97>:	mov    BYTE PTR [eax+0x804ece0],0x0
   0x0804a46d <+104>:	nop
   0x0804a46e <+105>:	leave
   0x0804a46f <+106>:	ret

; initialize the bomb
; Sets up the signal handler for SIGINT (Ctrl-C) to be sig_handler,
; then calls checkin("init bomb") to log that the bomb has been initialized.
initialize_bomb: 
   0x0804981f <+0>:	push   ebp
   0x08049820 <+1>:	mov    ebp,esp
   0x08049822 <+3>:	sub    esp,0x8
   0x08049825 <+6>:	sub    esp,0x8
   0x08049828 <+9>:	push   0x804965e ; <sig_handler>
   0x0804982d <+14>:	push   0x2
   0x0804982f <+16>:	call   0x80490f0 <__sysv_signal@plt>
   0x08049834 <+21>:	add    esp,0x10
   0x08049837 <+24>:	sub    esp,0xc
   0x0804983a <+27>:	push   0x804b4aa ; push "init bomb"
   0x0804983f <+32>:	call   0x804a607 <checkin> ; checkin "init bomb"
   0x08049844 <+37>:	add    esp,0x10
   0x08049847 <+40>:	nop
   0x08049848 <+41>:	leave
   0x08049849 <+42>:	ret


; Handler for the SIGINT signal (Ctrl-C). 
; Prints a message teasing the user, then exits the program with exit(16). 
sig_handler: 
   0x0804965e <+0>:	push   ebp
   0x0804965f <+1>:	mov    ebp,esp
   0x08049661 <+3>:	sub    esp,0x8
   0x08049664 <+6>:	sub    esp,0xc
   0x08049667 <+9>:	push   0x804b450
   0x0804966c <+14>:	call   0x80490e0 <puts@plt> ; "So you think you can stop the bomb with ctrl-c, do you?"
   0x08049671 <+19>:	add    esp,0x10
   0x08049674 <+22>:	sub    esp,0xc
   0x08049677 <+25>:	push   0x3
   0x08049679 <+27>:	call   0x8049080 <sleep@plt> ; sleep 3 seconds
   0x0804967e <+32>:	add    esp,0x10
   0x08049681 <+35>:	sub    esp,0xc
   0x08049684 <+38>:	push   0x804b488
   0x08049689 <+43>:	call   0x8049040 <printf@plt> ; Well...
   0x0804968e <+48>:	add    esp,0x10
   0x08049691 <+51>:	mov    eax,ds:0x804e604
   0x08049696 <+56>:	sub    esp,0xc
   0x08049699 <+59>:	push   eax
   0x0804969a <+60>:	call   0x8049050 <fflush@plt>
   0x0804969f <+65>:	add    esp,0x10
   0x080496a2 <+68>:	sub    esp,0xc
   0x080496a5 <+71>:	push   0x1
   0x080496a7 <+73>:	call   0x8049080 <sleep@plt>
   0x080496ac <+78>:	add    esp,0x10
   0x080496af <+81>:	sub    esp,0xc
   0x080496b2 <+84>:	push   0x804b490
   0x080496b7 <+89>:	call   0x80490e0 <puts@plt> ; OK. :-)
   0x080496bc <+94>:	add    esp,0x10
   0x080496bf <+97>:	sub    esp,0xc
   0x080496c2 <+100>:	push   0x10
   0x080496c4 <+102>:	call   0x8049100 <exit@plt>


checkin: 
   0x0804a607 <+0>:	push   ebp
   0x0804a608 <+1>:	mov    ebp,esp
   0x0804a60a <+3>:	sub    esp,0x8
   0x0804a60d <+6>:	sub    esp,0x8
   0x0804a610 <+9>:	push   0x22
   0x0804a612 <+11>:	push   DWORD PTR [ebp+0x8]
   0x0804a615 <+14>:	call   0x8049130 <strchr@plt>
   0x0804a61a <+19>:	add    esp,0x10
   0x0804a61d <+22>:	test   eax,eax
   0x0804a61f <+24>:	jne    0x804a635 <checkin+46>
   0x0804a621 <+26>:	sub    esp,0x8
   0x0804a624 <+29>:	push   0x27
   0x0804a626 <+31>:	push   DWORD PTR [ebp+0x8]
   0x0804a629 <+34>:	call   0x8049130 <strchr@plt>
   0x0804a62e <+39>:	add    esp,0x10
   0x0804a631 <+42>:	test   eax,eax
   0x0804a633 <+44>:	je     0x804a644 <checkin+61>
   0x0804a635 <+46>:	sub    esp,0x8
   0x0804a638 <+49>:	push   0x804bab9
   0x0804a63d <+54>:	push   0x1
   0x0804a63f <+56>:	call   0x80490a0 <err@plt>
   0x0804a644 <+61>:	sub    esp,0xc
   0x0804a647 <+64>:	push   DWORD PTR [ebp+0x8]
   0x0804a64a <+67>:	call   0x804a470 <checkin_output>
   0x0804a64f <+72>:	add    esp,0x10
   0x0804a652 <+75>:	nop
   0x0804a653 <+76>:	leave
   0x0804a654 <+77>:	ret


checkin_output: 
   0x0804a470 <+0>:	push   ebp
   0x0804a471 <+1>:	mov    ebp,esp
   0x0804a473 <+3>:	push   ebx
   0x0804a474 <+4>:	sub    esp,0x1000
   0x0804a47a <+10>:	or     DWORD PTR [esp],0x0
   0x0804a47e <+14>:	sub    esp,0x24
   0x0804a481 <+17>:	sub    esp,0x8
   0x0804a484 <+20>:	push   0x22
   0x0804a486 <+22>:	push   DWORD PTR [ebp+0x8]
   0x0804a489 <+25>:	call   0x8049130 <strchr@plt>
   0x0804a48e <+30>:	add    esp,0x10
   0x0804a491 <+33>:	test   eax,eax
   0x0804a493 <+35>:	je     0x804a4a4 <checkin_output+52>
   0x0804a495 <+37>:	sub    esp,0x8
   0x0804a498 <+40>:	push   0x804b9e5
   0x0804a49d <+45>:	push   0x1
   0x0804a49f <+47>:	call   0x80490a0 <err@plt>
   0x0804a4a4 <+52>:	mov    DWORD PTR [ebp-0x14],0x804ba00
   0x0804a4ab <+59>:	mov    DWORD PTR [ebp-0x18],0x804ba24
   0x0804a4b2 <+66>:	sub    esp,0x8
   0x0804a4b5 <+69>:	push   DWORD PTR [ebp-0x14]
   0x0804a4b8 <+72>:	push   DWORD PTR [ebp+0x8]
   0x0804a4bb <+75>:	push   0x804ece0
   0x0804a4c0 <+80>:	push   DWORD PTR [ebp-0x18]
   0x0804a4c3 <+83>:	push   0x800
   0x0804a4c8 <+88>:	lea    eax,[ebp-0x820]
   0x0804a4ce <+94>:	push   eax
   0x0804a4cf <+95>:	call   0x8049180 <snprintf@plt>
   0x0804a4d4 <+100>:	add    esp,0x20
   0x0804a4d7 <+103>:	sub    esp,0xc
   0x0804a4da <+106>:	lea    eax,[ebp-0x820]
   0x0804a4e0 <+112>:	push   eax
   0x0804a4e1 <+113>:	call   0x8049140 <strlen@plt>
   0x0804a4e6 <+118>:	add    esp,0x10
   0x0804a4e9 <+121>:	cmp    eax,0x7ff
   0x0804a4ee <+126>:	jne    0x804a502 <checkin_output+146>
   0x0804a4f0 <+128>:	sub    esp,0x4
   0x0804a4f3 <+131>:	push   DWORD PTR [ebp+0x8]
   0x0804a4f6 <+134>:	push   0x804ba5c
   0x0804a4fb <+139>:	push   0x1
   0x0804a4fd <+141>:	call   0x80490a0 <err@plt>
   0x0804a502 <+146>:	sub    esp,0x8
   0x0804a505 <+149>:	push   0x804ba73
   0x0804a50a <+154>:	lea    eax,[ebp-0x820]
   0x0804a510 <+160>:	push   eax
   0x0804a511 <+161>:	call   0x8049090 <popen@plt>
   0x0804a516 <+166>:	add    esp,0x10
   0x0804a519 <+169>:	mov    DWORD PTR [ebp-0x1c],eax
   0x0804a51c <+172>:	cmp    DWORD PTR [ebp-0x1c],0x0
   0x0804a520 <+176>:	jne    0x804a531 <checkin_output+193>
   0x0804a522 <+178>:	sub    esp,0x8
   0x0804a525 <+181>:	push   0x804ba75
   0x0804a52a <+186>:	push   0x1
   0x0804a52c <+188>:	call   0x80490a0 <err@plt>
   0x0804a531 <+193>:	sub    esp,0x4
   0x0804a534 <+196>:	push   0x800
   0x0804a539 <+201>:	push   0x0
   0x0804a53b <+203>:	lea    eax,[ebp-0x1020]
   0x0804a541 <+209>:	push   eax
   0x0804a542 <+210>:	call   0x8049170 <memset@plt>
   0x0804a547 <+215>:	add    esp,0x10
   0x0804a54a <+218>:	lea    eax,[ebp-0x1020]
   0x0804a550 <+224>:	mov    DWORD PTR [ebp-0xc],eax
   0x0804a553 <+227>:	mov    DWORD PTR [ebp-0x20],0x800
   0x0804a55a <+234>:	mov    eax,DWORD PTR [ebp-0x20]
   0x0804a55d <+237>:	mov    DWORD PTR [ebp-0x10],eax
   0x0804a560 <+240>:	jmp    0x804a5b3 <checkin_output+323>
   0x0804a562 <+242>:	sub    esp,0x4
   0x0804a565 <+245>:	push   DWORD PTR [ebp-0x1c]
   0x0804a568 <+248>:	push   DWORD PTR [ebp-0x10]
   0x0804a56b <+251>:	push   DWORD PTR [ebp-0xc]
   0x0804a56e <+254>:	call   0x8049060 <fgets@plt>
   0x0804a573 <+259>:	add    esp,0x10
   0x0804a576 <+262>:	test   eax,eax
   0x0804a578 <+264>:	je     0x804a5b3 <checkin_output+323>
   0x0804a57a <+266>:	sub    esp,0xc
   0x0804a57d <+269>:	lea    eax,[ebp-0x1020]
   0x0804a583 <+275>:	push   eax
   0x0804a584 <+276>:	call   0x8049140 <strlen@plt>
   0x0804a589 <+281>:	add    esp,0x10
   0x0804a58c <+284>:	lea    edx,[ebp-0x1020]
   0x0804a592 <+290>:	add    eax,edx
   0x0804a594 <+292>:	mov    DWORD PTR [ebp-0xc],eax
   0x0804a597 <+295>:	mov    ebx,DWORD PTR [ebp-0x20]
   0x0804a59a <+298>:	sub    esp,0xc
   0x0804a59d <+301>:	lea    eax,[ebp-0x1020]
   0x0804a5a3 <+307>:	push   eax
   0x0804a5a4 <+308>:	call   0x8049140 <strlen@plt>
   0x0804a5a9 <+313>:	add    esp,0x10
   0x0804a5ac <+316>:	sub    ebx,eax
   0x0804a5ae <+318>:	mov    edx,ebx
   0x0804a5b0 <+320>:	mov    DWORD PTR [ebp-0x10],edx
   0x0804a5b3 <+323>:	sub    esp,0xc
   0x0804a5b6 <+326>:	push   DWORD PTR [ebp-0x1c]
   0x0804a5b9 <+329>:	call   0x8049120 <feof@plt>
   0x0804a5be <+334>:	add    esp,0x10
   0x0804a5c1 <+337>:	test   eax,eax
   0x0804a5c3 <+339>:	je     0x804a562 <checkin_output+242>
   0x0804a5c5 <+341>:	sub    esp,0xc
   0x0804a5c8 <+344>:	push   DWORD PTR [ebp-0x1c]
   0x0804a5cb <+347>:	call   0x8049110 <pclose@plt>
   0x0804a5d0 <+352>:	add    esp,0x10
   0x0804a5d3 <+355>:	lea    eax,[ebp-0x1020]
   0x0804a5d9 <+361>:	movzx  eax,BYTE PTR [eax]
   0x0804a5dc <+364>:	test   al,al
   0x0804a5de <+366>:	jne    0x804a601 <checkin_output+401>
   0x0804a5e0 <+368>:	mov    eax,ds:0x804e5e0
   0x0804a5e5 <+373>:	push   eax
   0x0804a5e6 <+374>:	push   0x2c
   0x0804a5e8 <+376>:	push   0x1
   0x0804a5ea <+378>:	push   0x804ba8c
   0x0804a5ef <+383>:	call   0x80490b0 <fwrite@plt>
   0x0804a5f4 <+388>:	add    esp,0x10
   0x0804a5f7 <+391>:	sub    esp,0xc
   0x0804a5fa <+394>:	push   0x1
   0x0804a5fc <+396>:	call   0x8049100 <exit@plt>
   0x0804a601 <+401>:	nop
   0x0804a602 <+402>:	mov    ebx,DWORD PTR [ebp-0x4]
   0x0804a605 <+405>:	leave
   0x0804a606 <+406>:	ret

read_line:
   ; this function gets the user input at each stage and decides whether to explode the bomb
   0x080498e3 <+0>:	push   ebp
   0x080498e4 <+1>:	mov    ebp,esp
   0x080498e6 <+3>:	sub    esp,0x18
   0x080498e9 <+6>:	call   0x8049893 <skip>
   0x080498ee <+11>:	mov    DWORD PTR [ebp-0xc],eax
   0x080498f1 <+14>:	cmp    DWORD PTR [ebp-0xc],0x0
   0x080498f5 <+18>:	jne    0x8049970 <read_line+141>  ; [ebp - 12] != 0, jump to read_line+141
   0x080498f7 <+20>:	mov    edx,DWORD PTR ds:0x804e60c ; edx = infile
   0x080498fd <+26>:	mov    eax,ds:0x804e600 ; eax = stdin 
   0x08049902 <+31>:	cmp    edx,eax
   0x08049904 <+33>:	jne    0x8049920 <read_line+61>
   0x08049906 <+35>:	sub    esp,0xc
   0x08049909 <+38>:	push   0x804b4b4
   0x0804990e <+43>:	call   0x80490e0 <puts@plt>
   0x08049913 <+48>:	add    esp,0x10
   0x08049916 <+51>:	sub    esp,0xc
   0x08049919 <+54>:	push   0x8
   0x0804991b <+56>:	call   0x8049100 <exit@plt>
   0x08049920 <+61>:	sub    esp,0xc
   0x08049923 <+64>:	push   0x804b4d2
   0x08049928 <+69>:	call   0x80490d0 <getenv@plt> ; 
   0x0804992d <+74>:	add    esp,0x10
   0x08049930 <+77>:	test   eax,eax
   0x08049932 <+79>:	je     0x804993e <read_line+91>
   0x08049934 <+81>:	sub    esp,0xc
   0x08049937 <+84>:	push   0x0
   0x08049939 <+86>:	call   0x8049100 <exit@plt>
   0x0804993e <+91>:	mov    eax,ds:0x804e600 ; eax = stdin 
   0x08049943 <+96>:	mov    ds:0x804e60c,eax ; infile = stdin
   0x08049948 <+101>:	call   0x8049893 <skip>
   0x0804994d <+106>:	mov    DWORD PTR [ebp-0xc],eax
   0x08049950 <+109>:	cmp    DWORD PTR [ebp-0xc],0x0
   0x08049954 <+113>:	jne    0x8049970 <read_line+141>
   0x08049956 <+115>:	sub    esp,0xc
   0x08049959 <+118>:	push   0x804b4b4 ; Error: Premature EOF on stdin
   0x0804995e <+123>:	call   0x80490e0 <puts@plt> ; puts(Error: Premature EOF on stdin)
   0x08049963 <+128>:	add    esp,0x10
   0x08049966 <+131>:	sub    esp,0xc
   0x08049969 <+134>:	push   0x0
   0x0804996b <+136>:	call   0x8049100 <exit@plt>
   0x08049970 <+141>:	mov    edx,DWORD PTR ds:0x804ec60 ; edx = num_input_strings
   0x08049976 <+147>:	mov    eax,edx ; eax = num_input_strings
   0x08049978 <+149>:	shl    eax,0x2 ; eax = num_input_strings * 4
   0x0804997b <+152>:	add    eax,edx ; eax = num_input_strings * 4 + num_input_strings
   0x0804997d <+154>:	shl    eax,0x4
   0x08049980 <+157>:	add    eax,0x804e620
   0x08049985 <+162>:	sub    esp,0xc
   0x08049988 <+165>:	push   eax
   0x08049989 <+166>:	call   0x8049140 <strlen@plt>
   0x0804998e <+171>:	add    esp,0x10
   0x08049991 <+174>:	mov    DWORD PTR [ebp-0x10],eax
   0x08049994 <+177>:	cmp    DWORD PTR [ebp-0x10],0x4e
   0x08049998 <+181>:	jle    0x80499e7 <read_line+260> ; if the line is >= 78 chars, bomb explodes.
   0x0804999a <+183>:	sub    esp,0xc
   0x0804999d <+186>:	push   0x804b4dd  ; Error: Input line too long
   0x080499a2 <+191>:	call   0x80490e0 <puts@plt>
   0x080499a7 <+196>:	add    esp,0x10
   0x080499aa <+199>:	mov    edx,DWORD PTR ds:0x804ec60
   0x080499b0 <+205>:	lea    eax,[edx+0x1]
   0x080499b3 <+208>:	mov    ds:0x804ec60,eax
   0x080499b8 <+213>:	mov    eax,edx
   0x080499ba <+215>:	shl    eax,0x2
   0x080499bd <+218>:	add    eax,edx
   0x080499bf <+220>:	shl    eax,0x4
   0x080499c2 <+223>:	add    eax,0x804e620
   0x080499c7 <+228>:	mov    DWORD PTR [eax],0x742a2a2a
   0x080499cd <+234>:	mov    DWORD PTR [eax+0x4],0x636e7572
   0x080499d4 <+241>:	mov    DWORD PTR [eax+0x8],0x64657461
   0x080499db <+248>:	mov    DWORD PTR [eax+0xc],0x2a2a2a
   0x080499e2 <+255>:	call   0x8049a92 <explode_bomb>
   0x080499e7 <+260>:	mov    edx,DWORD PTR ds:0x804ec60 ; if input is valid length
   0x080499ed <+266>:	mov    eax,DWORD PTR [ebp-0x10]  ; eax = local length of input line
   0x080499f0 <+269>:	lea    ecx,[eax-0x1]
   0x080499f3 <+272>:	mov    eax,edx
   0x080499f5 <+274>:	shl    eax,0x2
   0x080499f8 <+277>:	add    eax,edx
   0x080499fa <+279>:	shl    eax,0x4
   0x080499fd <+282>:	add    eax,ecx
   0x080499ff <+284>:	add    eax,0x804e620
   0x08049a04 <+289>:	mov    BYTE PTR [eax],0x0
   0x08049a07 <+292>:	mov    edx,DWORD PTR ds:0x804ec60
   0x08049a0d <+298>:	lea    eax,[edx+0x1]
   0x08049a10 <+301>:	mov    ds:0x804ec60,eax
   0x08049a15 <+306>:	mov    eax,edx
   0x08049a17 <+308>:	shl    eax,0x2
   0x08049a1a <+311>:	add    eax,edx
   0x08049a1c <+313>:	shl    eax,0x4
   0x08049a1f <+316>:	add    eax,0x804e620
   0x08049a24 <+321>:	leave
   0x08049a25 <+322>:	ret

explode_bomb:
   0x08049a92 <+0>:	push   ebp
   0x08049a93 <+1>:	mov    ebp,esp
   0x08049a95 <+3>:	sub    esp,0x8
   0x08049a98 <+6>:	sub    esp,0x8
   0x08049a9b <+9>:	push   0x804b518
   0x08049aa0 <+14>:	push   0x804b7d1
   0x08049aa5 <+19>:	call   0x8049040 <printf@plt>
   0x08049aaa <+24>:	add    esp,0x10
   0x08049aad <+27>:	sub    esp,0xc
   0x08049ab0 <+30>:	push   0x804b7d6
   0x08049ab5 <+35>:	call   0x80490e0 <puts@plt>
   0x08049aba <+40>:	add    esp,0x10
   0x08049abd <+43>:	sub    esp,0xc
   0x08049ac0 <+46>:	push   0x0
   0x08049ac2 <+48>:	call   0x8049a26 <notify>
   0x08049ac7 <+53>:	add    esp,0x10
   0x08049aca <+56>:	sub    esp,0xc
   0x08049acd <+59>:	push   0x804b7f4
   0x08049ad2 <+64>:	call   0x80490e0 <puts@plt>
   0x08049ad7 <+69>:	add    esp,0x10
   0x08049ada <+72>:	sub    esp,0xc
   0x08049add <+75>:	push   0x8
   0x08049adf <+77>:	call   0x8049100 <exit@plt>

notify: 
   0x08049a26 <+0>:	push   ebp
   0x08049a27 <+1>:	mov    ebp,esp
   0x08049a29 <+3>:	sub    esp,0x408
   0x08049a2f <+9>:	mov    eax,ds:0x804ec60
   0x08049a34 <+14>:	lea    edx,[eax-0x1]
   0x08049a37 <+17>:	mov    eax,edx
   0x08049a39 <+19>:	shl    eax,0x2
   0x08049a3c <+22>:	add    eax,edx
   0x08049a3e <+24>:	shl    eax,0x4
   0x08049a41 <+27>:	lea    edx,[eax+0x804e620]
   0x08049a47 <+33>:	mov    eax,ds:0x804ec64
   0x08049a4c <+38>:	cmp    DWORD PTR [ebp+0x8],0x0
   0x08049a50 <+42>:	je     0x8049a59 <notify+51>
   0x08049a52 <+44>:	mov    ecx,0x804b4f8
   0x08049a57 <+49>:	jmp    0x8049a5e <notify+56>
   0x08049a59 <+51>:	mov    ecx,0x804b500
   0x08049a5e <+56>:	sub    esp,0x8
   0x08049a61 <+59>:	push   edx
   0x08049a62 <+60>:	push   eax
   0x08049a63 <+61>:	push   ecx
   0x08049a64 <+62>:	push   0x804b509
   0x08049a69 <+67>:	push   0x400
   0x08049a6e <+72>:	lea    eax,[ebp-0x408]
   0x08049a74 <+78>:	push   eax
   0x08049a75 <+79>:	call   0x8049180 <snprintf@plt>
   0x08049a7a <+84>:	add    esp,0x20
   0x08049a7d <+87>:	sub    esp,0xc
   0x08049a80 <+90>:	lea    eax,[ebp-0x408]
   0x08049a86 <+96>:	push   eax
   0x08049a87 <+97>:	call   0x804a607 <checkin>
   0x08049a8c <+102>:	add    esp,0x10
   0x08049a8f <+105>:	nop
   0x08049a90 <+106>:	leave
   0x08049a91 <+107>:	ret

; not done reversing this yet
skip:
   0x08049893 <+0>:	push   ebp
   0x08049894 <+1>:	mov    ebp,esp
   0x08049896 <+3>:	sub    esp,0x18
   0x08049899 <+6>:	mov    ecx,DWORD PTR ds:0x804e60c ; ecx = infile 
   0x0804989f <+12>:	mov    edx,DWORD PTR ds:0x804ec60 ; edx = num_input_strings
   0x080498a5 <+18>:	mov    eax,edx
   0x080498a7 <+20>:	shl    eax,0x2
   0x080498aa <+23>:	add    eax,edx
   0x080498ac <+25>:	shl    eax,0x4
   0x080498af <+28>:	add    eax,0x804e620
   0x080498b4 <+33>:	sub    esp,0x4
   0x080498b7 <+36>:	push   ecx
   0x080498b8 <+37>:	push   0x50
   0x080498ba <+39>:	push   eax
   0x080498bb <+40>:	call   0x8049060 <fgets@plt>
   0x080498c0 <+45>:	add    esp,0x10
   0x080498c3 <+48>:	mov    DWORD PTR [ebp-0xc],eax
   0x080498c6 <+51>:	cmp    DWORD PTR [ebp-0xc],0x0
   0x080498ca <+55>:	je     0x80498de <skip+75>
   0x080498cc <+57>:	sub    esp,0xc
   0x080498cf <+60>:	push   DWORD PTR [ebp-0xc]
   0x080498d2 <+63>:	call   0x804984a <blank_line>
   0x080498d7 <+68>:	add    esp,0x10
   0x080498da <+71>:	test   eax,eax
   0x080498dc <+73>:	jne    0x8049899 <skip+6>
   0x080498de <+75>:	mov    eax,DWORD PTR [ebp-0xc]
   0x080498e1 <+78>:	leave
   0x080498e2 <+79>:	ret

blank_line: 
   0x0804984a <+0>:	push   ebp
   0x0804984b <+1>:	mov    ebp,esp
   0x0804984d <+3>:	sub    esp,0x8
   0x08049850 <+6>:	jmp    0x8049882 <blank_line+56>
   0x08049852 <+8>:	call   0x80491d0 <__ctype_b_loc@plt>
   0x08049857 <+13>:	mov    ecx,DWORD PTR [eax]
   0x08049859 <+15>:	mov    eax,DWORD PTR [ebp+0x8]
   0x0804985c <+18>:	lea    edx,[eax+0x1]
   0x0804985f <+21>:	mov    DWORD PTR [ebp+0x8],edx
   0x08049862 <+24>:	movzx  eax,BYTE PTR [eax]
   0x08049865 <+27>:	movsx  eax,al
   0x08049868 <+30>:	add    eax,eax
   0x0804986a <+32>:	add    eax,ecx
   0x0804986c <+34>:	movzx  eax,WORD PTR [eax]
   0x0804986f <+37>:	movzx  eax,ax
   0x08049872 <+40>:	and    eax,0x2000
   0x08049877 <+45>:	test   eax,eax
   0x08049879 <+47>:	jne    0x8049882 <blank_line+56>
   0x0804987b <+49>:	mov    eax,0x0
   0x08049880 <+54>:	jmp    0x8049891 <blank_line+71>
   0x08049882 <+56>:	mov    eax,DWORD PTR [ebp+0x8]
   0x08049885 <+59>:	movzx  eax,BYTE PTR [eax]
   0x08049888 <+62>:	test   al,al
   0x0804988a <+64>:	jne    0x8049852 <blank_line+8>
   0x0804988c <+66>:	mov    eax,0x1
   0x08049891 <+71>:	leave
   0x08049892 <+72>:	ret

main:   
   0x080492f6 <+0>:	lea    ecx,[esp+0x4]
   0x080492fa <+4>:	and    esp,0xfffffff0
   0x080492fd <+7>:	push   DWORD PTR [ecx-0x4]
   0x08049300 <+10>:	push   ebp
   0x08049301 <+11>:	mov    ebp,esp
   0x08049303 <+13>:	push   ebx
   0x08049304 <+14>:	push   ecx
   0x08049305 <+15>:	mov    ebx,ecx
   0x08049307 <+17>:	cmp    DWORD PTR [ebx],0x1 
   0x0804930a <+20>:	jne    0x8049318 <main+34> ; if not 1, jump to check if 2
   0x0804930c <+22>:	mov    eax,ds:0x804e600
   0x08049311 <+27>:	mov    ds:0x804e60c,eax
   0x08049316 <+32>:	jmp    0x804938d <main+151>
   0x08049318 <+34>:	cmp    DWORD PTR [ebx],0x2
   0x0804931b <+37>:	jne    0x804936d <main+119>
   0x0804931d <+39>:	mov    eax,DWORD PTR [ebx+0x4]
   0x08049320 <+42>:	add    eax,0x4
   0x08049323 <+45>:	mov    eax,DWORD PTR [eax]
   0x08049325 <+47>:	sub    esp,0x8
   0x08049328 <+50>:	push   0x804b008
   0x0804932d <+55>:	push   eax
   0x0804932e <+56>:	call   0x8049160 <fopen@plt>   ; opening some file 
   0x08049333 <+61>:	add    esp,0x10
   0x08049336 <+64>:	mov    ds:0x804e60c,eax
   0x0804933b <+69>:	mov    eax,ds:0x804e60c
   0x08049340 <+74>:	test   eax,eax
   0x08049342 <+76>:	jne    0x804938d <main+151>   ; if file opened successfully, jump to main+151
   0x08049344 <+78>:	mov    eax,DWORD PTR [ebx+0x4]
   0x08049347 <+81>:	add    eax,0x4
   0x0804934a <+84>:	mov    edx,DWORD PTR [eax]
   0x0804934c <+86>:	mov    eax,DWORD PTR [ebx+0x4]
   0x0804934f <+89>:	mov    eax,DWORD PTR [eax]
   0x08049351 <+91>:	sub    esp,0x4
   0x08049354 <+94>:	push   edx
   0x08049355 <+95>:	push   eax
   0x08049356 <+96>:	push   0x804b00a
   0x0804935b <+101>:	call   0x8049040 <printf@plt> ; print "%s: Error: Couldn't open %s"
   0x08049360 <+106>:	add    esp,0x10
   0x08049363 <+109>:	sub    esp,0xc
   0x08049366 <+112>:	push   0x8
   0x08049368 <+114>:	call   0x8049100 <exit@plt>
   0x0804936d <+119>:	mov    eax,DWORD PTR [ebx+0x4]
   0x08049370 <+122>:	mov    eax,DWORD PTR [eax]
   0x08049372 <+124>:	sub    esp,0x8
   0x08049375 <+127>:	push   eax
   0x08049376 <+128>:	push   0x804b027
   0x0804937b <+133>:	call   0x8049040 <printf@plt> ; print "Usage: %s [<input_file>]"
   0x08049380 <+138>:	add    esp,0x10
   0x08049383 <+141>:	sub    esp,0xc
   0x08049386 <+144>:	push   0x8
   0x08049388 <+146>:	call   0x8049100 <exit@plt>
   0x0804938d <+151>:	call   0x804a405 <set_apikey>       ; set the API key 
   0x08049392 <+156>:	call   0x804981f <initialize_bomb>  ; initialize the bomb
   0x08049397 <+161>:	sub    esp,0xc
   0x0804939a <+164>:	push   0x804b044
   0x0804939f <+169>:	call   0x80490e0 <puts@plt>      ; print the welcome banner, we can find it if we look at 0x804b044 in strings
   0x080493a4 <+174>:	add    esp,0x10
   0x080493a7 <+177>:	sub    esp,0xc
   0x080493aa <+180>:	push   0x804b1f8                 
   0x080493af <+185>:	call   0x80490e0 <puts@plt>      ; puts("Welcome to my fiendish little bomb. You have N? phases with")
   0x080493b4 <+190>:	add    esp,0x10
   0x080493b7 <+193>:	sub    esp,0xc
   0x080493ba <+196>:	push   0x804b234        
   0x080493bf <+201>:	call   0x80490e0 <puts@plt>   ; puts("which to blow yourself up. See you alive!")
   0x080493c4 <+206>:	add    esp,0x10
   0x080493c7 <+209>:	mov    eax,ds:0x804ec64       ; eax = current phase
   0x080493cc <+214>:	add    eax,0x1
   0x080493cf <+217>:	mov    ds:0x804ec64,eax      ; increment the phase counter
   0x080493d4 <+222>:	sub    esp,0x8
   0x080493d7 <+225>:	push   0x804b25e
   0x080493dc <+230>:	push   0x804b27c
   0x080493e1 <+235>:	call   0x8049040 <printf@plt> ; printf("(hint: %s)", ?)
   0x080493e6 <+240>:	add    esp,0x10
   0x080493e9 <+243>:	call   0x80498e3 <read_line>
   0x080493ee <+248>:	sub    esp,0xc
   0x080493f1 <+251>:	push   eax
   0x080493f2 <+252>:	call   0x8049caa <phase_strcmp>  ; compare input to expected string, explode if not equal. 
   0x080493f7 <+257>:	add    esp,0x10
   0x080493fa <+260>:	call   0x8049ae4 <phase_defused>
   0x080493ff <+265>:	sub    esp,0xc
   0x08049402 <+268>:	push   0x804b28c
   0x08049407 <+273>:	call   0x80490e0 <puts@plt>     ; puts("Phase 1 defused. How about the next one?")
   0x0804940c <+278>:	add    esp,0x10
   0x0804940f <+281>:	mov    eax,ds:0x804ec64       ; eax = current phase
   0x08049414 <+286>:	add    eax,0x1             ; increment phase counter
   0x08049417 <+289>:	mov    ds:0x804ec64,eax    ; store back to current phase
   0x0804941c <+294>:	sub    esp,0x8
   0x0804941f <+297>:	push   0x804b2b5  ; rock? paper? scissors?
   0x08049424 <+302>:	push   0x804b27c  ; (hint: %s)
   0x08049429 <+307>:	call   0x8049040 <printf@plt>  ; (hint: rock? paper? scissors?)
   0x0804942e <+312>:	add    esp,0x10
   0x08049431 <+315>:	call   0x80498e3 <read_line>
   0x08049436 <+320>:	sub    esp,0xc
   0x08049439 <+323>:	push   eax                 ; push the input line
   0x0804943a <+324>:	call   0x8049d46 <phase_funcall>
   0x0804943f <+329>:	add    esp,0x10
   0x08049442 <+332>:	call   0x8049ae4 <phase_defused>
   0x08049447 <+337>:	sub    esp,0xc
   0x0804944a <+340>:	push   0x804b2cc
   0x0804944f <+345>:	call   0x80490e0 <puts@plt>
   0x08049454 <+350>:	add    esp,0x10
   0x08049457 <+353>:	mov    eax,ds:0x804ec64
   0x0804945c <+358>:	add    eax,0x1
   0x0804945f <+361>:	mov    ds:0x804ec64,eax
   0x08049464 <+366>:	sub    esp,0x8
   0x08049467 <+369>:	push   0x804b2ec
   0x0804946c <+374>:	push   0x804b27c
   0x08049471 <+379>:	call   0x8049040 <printf@plt>
   0x08049476 <+384>:	add    esp,0x10
   0x08049479 <+387>:	call   0x80498e3 <read_line>
   0x0804947e <+392>:	sub    esp,0xc
   0x08049481 <+395>:	push   eax
   0x08049482 <+396>:	call   0x8049d69 <phase_password>   ; check that input doesn't match expected password
   0x08049487 <+401>:	add    esp,0x10
   0x0804948a <+404>:	call   0x8049ae4 <phase_defused>
   0x0804948f <+409>:	sub    esp,0xc
   0x08049492 <+412>:	push   0x804b2f8
   0x08049497 <+417>:	call   0x80490e0 <puts@plt>      ; Yes, don't trust anyone. Let's move.
   0x0804949c <+422>:	add    esp,0x10
   0x0804949f <+425>:	mov    eax,ds:0x804ec64
   0x080494a4 <+430>:	add    eax,0x1
   0x080494a7 <+433>:	mov    ds:0x804ec64,eax
   0x080494ac <+438>:	sub    esp,0x8
   0x080494af <+441>:	push   0x804b31d  
   0x080494b4 <+446>:	push   0x804b27c
   0x080494b9 <+451>:	call   0x8049040 <printf@plt> ; ( hint: quick)
   0x080494be <+456>:	add    esp,0x10
   0x080494c1 <+459>:	call   0x80498e3 <read_line> ; 
   0x080494c6 <+464>:	sub    esp,0xc
   0x080494c9 <+467>:	push   eax
   0x080494ca <+468>:	call   0x8049d9d <phase_quick>   ; 
   0x080494cf <+473>:	add    esp,0x10
   0x080494d2 <+476>:	call   0x8049ae4 <phase_defused>
   0x080494d7 <+481>:	sub    esp,0xc
   0x080494da <+484>:	push   0x804b323
   0x080494df <+489>:	call   0x80490e0 <puts@plt>
   0x080494e4 <+494>:	add    esp,0x10
   0x080494e7 <+497>:	mov    eax,ds:0x804ec64
   0x080494ec <+502>:	add    eax,0x1
   0x080494ef <+505>:	mov    ds:0x804ec64,eax
   0x080494f4 <+510>:	sub    esp,0x8
   0x080494f7 <+513>:	push   0x804b340
   0x080494fc <+518>:	push   0x804b27c
   0x08049501 <+523>:	call   0x8049040 <printf@plt>
   0x08049506 <+528>:	add    esp,0x10
   0x08049509 <+531>:	call   0x80498e3 <read_line>
   0x0804950e <+536>:	sub    esp,0xc
   0x08049511 <+539>:	push   eax
   0x08049512 <+540>:	call   0x8049e04 <phase_jump>
   0x08049517 <+545>:	add    esp,0x10
   0x0804951a <+548>:	call   0x8049ae4 <phase_defused>
   0x0804951f <+553>:	sub    esp,0xc
   0x08049522 <+556>:	push   0x804b345
   0x08049527 <+561>:	call   0x80490e0 <puts@plt>
   0x0804952c <+566>:	add    esp,0x10
   0x0804952f <+569>:	mov    eax,ds:0x804ec64
   0x08049534 <+574>:	add    eax,0x1
   0x08049537 <+577>:	mov    ds:0x804ec64,eax
   0x0804953c <+582>:	sub    esp,0x8
   0x0804953f <+585>:	push   0x804b354
   0x08049544 <+590>:	push   0x804b27c
   0x08049549 <+595>:	call   0x8049040 <printf@plt>
   0x0804954e <+600>:	add    esp,0x10
   0x08049551 <+603>:	call   0x80498e3 <read_line>
   0x08049556 <+608>:	sub    esp,0xc
   0x08049559 <+611>:	push   eax
   0x0804955a <+612>:	call   0x8049f2c <phase_binary>
   0x0804955f <+617>:	add    esp,0x10
   0x08049562 <+620>:	call   0x8049ae4 <phase_defused>
   0x08049567 <+625>:	sub    esp,0xc
   0x0804956a <+628>:	push   0x804b35c
   0x0804956f <+633>:	call   0x80490e0 <puts@plt>
   0x08049574 <+638>:	add    esp,0x10
   0x08049577 <+641>:	mov    eax,ds:0x804ec64
   0x0804957c <+646>:	add    eax,0x1
   0x0804957f <+649>:	mov    ds:0x804ec64,eax
   0x08049584 <+654>:	sub    esp,0x8
   0x08049587 <+657>:	push   0x804b380
   0x0804958c <+662>:	push   0x804b27c
   0x08049591 <+667>:	call   0x8049040 <printf@plt>
   0x08049596 <+672>:	add    esp,0x10
   0x08049599 <+675>:	call   0x80498e3 <read_line>
   0x0804959e <+680>:	sub    esp,0xc
   0x080495a1 <+683>:	push   eax
   0x080495a2 <+684>:	call   0x8049faa <phase_array>
   0x080495a7 <+689>:	add    esp,0x10
   0x080495aa <+692>:	call   0x8049ae4 <phase_defused>
   0x080495af <+697>:	sub    esp,0xc
   0x080495b2 <+700>:	push   0x804b386
   0x080495b7 <+705>:	call   0x80490e0 <puts@plt>
   0x080495bc <+710>:	add    esp,0x10
   0x080495bf <+713>:	mov    eax,ds:0x804ec64
   0x080495c4 <+718>:	add    eax,0x1
   0x080495c7 <+721>:	mov    ds:0x804ec64,eax
   0x080495cc <+726>:	sub    esp,0x8
   0x080495cf <+729>:	push   0x804b3a4
   0x080495d4 <+734>:	push   0x804b27c
   0x080495d9 <+739>:	call   0x8049040 <printf@plt>
   0x080495de <+744>:	add    esp,0x10
   0x080495e1 <+747>:	call   0x80498e3 <read_line>
   0x080495e6 <+752>:	sub    esp,0xc
   0x080495e9 <+755>:	push   eax
   0x080495ea <+756>:	call   0x804a032 <phase_list> 
   0x080495ef <+761>:	add    esp,0x10
   0x080495f2 <+764>:	call   0x8049ae4 <phase_defused> ;
   0x080495f7 <+769>:	sub    esp,0xc
   0x080495fa <+772>:	push   0x804b3ac
   0x080495ff <+777>:	call   0x80490e0 <puts@plt>
   0x08049604 <+782>:	add    esp,0x10
   0x08049607 <+785>:	mov    eax,ds:0x804ec64
   0x0804960c <+790>:	add    eax,0x1
   0x0804960f <+793>:	mov    ds:0x804ec64,eax
   0x08049614 <+798>:	sub    esp,0x8
   0x08049617 <+801>:	push   0x804b3e0
   0x0804961c <+806>:	push   0x804b27c
   0x08049621 <+811>:	call   0x8049040 <printf@plt>
   0x08049626 <+816>:	add    esp,0x10
   0x08049629 <+819>:	call   0x80498e3 <read_line>
   0x0804962e <+824>:	sub    esp,0xc
   0x08049631 <+827>:	push   eax
   0x08049632 <+828>:	call   0x804a379 <phase_pi>
   0x08049637 <+833>:	add    esp,0x10
   0x0804963a <+836>:	call   0x8049ae4 <phase_defused>
   0x0804963f <+841>:	sub    esp,0xc
   0x08049642 <+844>:	push   0x804b3ec
   0x08049647 <+849>:	call   0x80490e0 <puts@plt>
   0x0804964c <+854>:	add    esp,0x10
   0x0804964f <+857>:	mov    eax,0x0
   0x08049654 <+862>:	lea    esp,[ebp-0x8]
   0x08049657 <+865>:	pop    ecx
   0x08049658 <+866>:	pop    ebx
   0x08049659 <+867>:	pop    ebp
   0x0804965a <+868>:	lea    esp,[ecx-0x4]
   0x0804965d <+871>:	ret
