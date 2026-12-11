
target:     file format elf32-i386


Disassembly of section .init:

08049000 <_init>:
 8049000:	53                   	push   ebx
 8049001:	83 ec 08             	sub    esp,0x8
 8049004:	e8 a7 00 00 00       	call   80490b0 <__x86.get_pc_thunk.bx>
 8049009:	81 c3 eb 2f 00 00    	add    ebx,0x2feb
 804900f:	8b 83 fc ff ff ff    	mov    eax,DWORD PTR [ebx-0x4]
 8049015:	85 c0                	test   eax,eax
 8049017:	74 02                	je     804901b <_init+0x1b>
 8049019:	ff d0                	call   eax
 804901b:	83 c4 08             	add    esp,0x8
 804901e:	5b                   	pop    ebx
 804901f:	c3                   	ret

Disassembly of section .plt:

08049020 <__libc_start_main@plt-0x10>:
 8049020:	ff 35 f8 bf 04 08    	push   DWORD PTR ds:0x804bff8
 8049026:	ff 25 fc bf 04 08    	jmp    DWORD PTR ds:0x804bffc
 804902c:	00 00                	add    BYTE PTR [eax],al
	...

08049030 <__libc_start_main@plt>:
 8049030:	ff 25 00 c0 04 08    	jmp    DWORD PTR ds:0x804c000
 8049036:	68 00 00 00 00       	push   0x0
 804903b:	e9 e0 ff ff ff       	jmp    8049020 <_init+0x20>

08049040 <geteuid@plt>:
 8049040:	ff 25 04 c0 04 08    	jmp    DWORD PTR ds:0x804c004
 8049046:	68 08 00 00 00       	push   0x8
 804904b:	e9 d0 ff ff ff       	jmp    8049020 <_init+0x20>

08049050 <setreuid@plt>:
 8049050:	ff 25 08 c0 04 08    	jmp    DWORD PTR ds:0x804c008
 8049056:	68 10 00 00 00       	push   0x10
 804905b:	e9 c0 ff ff ff       	jmp    8049020 <_init+0x20>

Disassembly of section .text:

08049060 <_start>:
 8049060:	31 ed                	xor    ebp,ebp
 8049062:	5e                   	pop    esi
 8049063:	89 e1                	mov    ecx,esp
 8049065:	83 e4 f0             	and    esp,0xfffffff0
 8049068:	50                   	push   eax
 8049069:	54                   	push   esp
 804906a:	52                   	push   edx
 804906b:	e8 19 00 00 00       	call   8049089 <_start+0x29>
 8049070:	81 c3 84 2f 00 00    	add    ebx,0x2f84
 8049076:	6a 00                	push   0x0
 8049078:	6a 00                	push   0x0
 804907a:	51                   	push   ecx
 804907b:	56                   	push   esi
 804907c:	8d 83 99 d0 ff ff    	lea    eax,[ebx-0x2f67]
 8049082:	50                   	push   eax
 8049083:	e8 a8 ff ff ff       	call   8049030 <__libc_start_main@plt>
 8049088:	f4                   	hlt
 8049089:	8b 1c 24             	mov    ebx,DWORD PTR [esp]
 804908c:	c3                   	ret

0804908d <__wrap_main>:
 804908d:	e9 c6 07 00 00       	jmp    8049858 <main>
 8049092:	66 90                	xchg   ax,ax
 8049094:	66 90                	xchg   ax,ax
 8049096:	66 90                	xchg   ax,ax
 8049098:	66 90                	xchg   ax,ax
 804909a:	66 90                	xchg   ax,ax
 804909c:	66 90                	xchg   ax,ax
 804909e:	66 90                	xchg   ax,ax

080490a0 <_dl_relocate_static_pie>:
 80490a0:	f3 0f 1e fb          	endbr32
 80490a4:	c3                   	ret
 80490a5:	66 90                	xchg   ax,ax
 80490a7:	66 90                	xchg   ax,ax
 80490a9:	66 90                	xchg   ax,ax
 80490ab:	66 90                	xchg   ax,ax
 80490ad:	66 90                	xchg   ax,ax
 80490af:	90                   	nop

080490b0 <__x86.get_pc_thunk.bx>:
 80490b0:	8b 1c 24             	mov    ebx,DWORD PTR [esp]
 80490b3:	c3                   	ret
 80490b4:	66 90                	xchg   ax,ax
 80490b6:	66 90                	xchg   ax,ax
 80490b8:	66 90                	xchg   ax,ax
 80490ba:	66 90                	xchg   ax,ax
 80490bc:	66 90                	xchg   ax,ax
 80490be:	66 90                	xchg   ax,ax

080490c0 <deregister_tm_clones>:
 80490c0:	b8 18 c0 04 08       	mov    eax,0x804c018
 80490c5:	3d 18 c0 04 08       	cmp    eax,0x804c018
 80490ca:	74 24                	je     80490f0 <deregister_tm_clones+0x30>
 80490cc:	b8 00 00 00 00       	mov    eax,0x0
 80490d1:	85 c0                	test   eax,eax
 80490d3:	74 1b                	je     80490f0 <deregister_tm_clones+0x30>
 80490d5:	55                   	push   ebp
 80490d6:	89 e5                	mov    ebp,esp
 80490d8:	83 ec 14             	sub    esp,0x14
 80490db:	68 18 c0 04 08       	push   0x804c018
 80490e0:	ff d0                	call   eax
 80490e2:	83 c4 10             	add    esp,0x10
 80490e5:	c9                   	leave
 80490e6:	c3                   	ret
 80490e7:	2e 8d b4 26 00 00 00 	lea    esi,cs:[esi+eiz*1+0x0]
 80490ee:	00 
 80490ef:	90                   	nop
 80490f0:	c3                   	ret
 80490f1:	2e 8d b4 26 00 00 00 	lea    esi,cs:[esi+eiz*1+0x0]
 80490f8:	00 
 80490f9:	8d b4 26 00 00 00 00 	lea    esi,[esi+eiz*1+0x0]

08049100 <register_tm_clones>:
 8049100:	b8 18 c0 04 08       	mov    eax,0x804c018
 8049105:	2d 18 c0 04 08       	sub    eax,0x804c018
 804910a:	89 c2                	mov    edx,eax
 804910c:	c1 e8 1f             	shr    eax,0x1f
 804910f:	c1 fa 02             	sar    edx,0x2
 8049112:	01 d0                	add    eax,edx
 8049114:	d1 f8                	sar    eax,1
 8049116:	74 20                	je     8049138 <register_tm_clones+0x38>
 8049118:	ba 00 00 00 00       	mov    edx,0x0
 804911d:	85 d2                	test   edx,edx
 804911f:	74 17                	je     8049138 <register_tm_clones+0x38>
 8049121:	55                   	push   ebp
 8049122:	89 e5                	mov    ebp,esp
 8049124:	83 ec 10             	sub    esp,0x10
 8049127:	50                   	push   eax
 8049128:	68 18 c0 04 08       	push   0x804c018
 804912d:	ff d2                	call   edx
 804912f:	83 c4 10             	add    esp,0x10
 8049132:	c9                   	leave
 8049133:	c3                   	ret
 8049134:	8d 74 26 00          	lea    esi,[esi+eiz*1+0x0]
 8049138:	c3                   	ret
 8049139:	8d b4 26 00 00 00 00 	lea    esi,[esi+eiz*1+0x0]

08049140 <__do_global_dtors_aux>:
 8049140:	f3 0f 1e fb          	endbr32
 8049144:	80 3d 20 c0 04 08 00 	cmp    BYTE PTR ds:0x804c020,0x0
 804914b:	75 1b                	jne    8049168 <__do_global_dtors_aux+0x28>
 804914d:	55                   	push   ebp
 804914e:	89 e5                	mov    ebp,esp
 8049150:	83 ec 08             	sub    esp,0x8
 8049153:	e8 68 ff ff ff       	call   80490c0 <deregister_tm_clones>
 8049158:	c6 05 20 c0 04 08 01 	mov    BYTE PTR ds:0x804c020,0x1
 804915f:	c9                   	leave
 8049160:	c3                   	ret
 8049161:	8d b4 26 00 00 00 00 	lea    esi,[esi+eiz*1+0x0]
 8049168:	c3                   	ret
 8049169:	8d b4 26 00 00 00 00 	lea    esi,[esi+eiz*1+0x0]

08049170 <frame_dummy>:
 8049170:	f3 0f 1e fb          	endbr32
 8049174:	eb 8a                	jmp    8049100 <register_tm_clones>

08049176 <syscall3>:
 8049176:	50                   	push   eax
 8049177:	53                   	push   ebx
 8049178:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 804917c:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049182:	83 eb 04             	sub    ebx,0x4
 8049185:	89 03                	mov    DWORD PTR [ebx],eax
 8049187:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 804918d:	5b                   	pop    ebx
 804918e:	58                   	pop    eax
 804918f:	55                   	push   ebp
 8049190:	50                   	push   eax
 8049191:	53                   	push   ebx
 8049192:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 8049196:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 804919c:	83 eb 04             	sub    ebx,0x4
 804919f:	89 03                	mov    DWORD PTR [ebx],eax
 80491a1:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80491a7:	5b                   	pop    ebx
 80491a8:	58                   	pop    eax
 80491a9:	89 e5                	mov    ebp,esp
 80491ab:	53                   	push   ebx
 80491ac:	83 ec 04             	sub    esp,0x4
 80491af:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 80491b2:	8b 5d 0c             	mov    ebx,DWORD PTR [ebp+0xc]
 80491b5:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
 80491b8:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
 80491bb:	cd 80                	int    0x80
 80491bd:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
 80491c0:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
 80491c3:	8b 5d fc             	mov    ebx,DWORD PTR [ebp-0x4]
 80491c6:	89 ec                	mov    esp,ebp
 80491c8:	50                   	push   eax
 80491c9:	53                   	push   ebx
 80491ca:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80491d0:	8b 03                	mov    eax,DWORD PTR [ebx]
 80491d2:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 80491d6:	83 c3 04             	add    ebx,0x4
 80491d9:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80491df:	5b                   	pop    ebx
 80491e0:	58                   	pop    eax
 80491e1:	5d                   	pop    ebp
 80491e2:	50                   	push   eax
 80491e3:	53                   	push   ebx
 80491e4:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80491ea:	8b 03                	mov    eax,DWORD PTR [ebx]
 80491ec:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 80491f0:	83 c3 04             	add    ebx,0x4
 80491f3:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80491f9:	5b                   	pop    ebx
 80491fa:	58                   	pop    eax
 80491fb:	c3                   	ret

080491fc <strlen>:
 80491fc:	50                   	push   eax
 80491fd:	53                   	push   ebx
 80491fe:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 8049202:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049208:	83 eb 04             	sub    ebx,0x4
 804920b:	89 03                	mov    DWORD PTR [ebx],eax
 804920d:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049213:	5b                   	pop    ebx
 8049214:	58                   	pop    eax
 8049215:	55                   	push   ebp
 8049216:	50                   	push   eax
 8049217:	53                   	push   ebx
 8049218:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 804921c:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049222:	83 eb 04             	sub    ebx,0x4
 8049225:	89 03                	mov    DWORD PTR [ebx],eax
 8049227:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 804922d:	5b                   	pop    ebx
 804922e:	58                   	pop    eax
 804922f:	89 e5                	mov    ebp,esp
 8049231:	83 ec 04             	sub    esp,0x4
 8049234:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
 804923b:	eb 04                	jmp    8049241 <strlen+0x45>
 804923d:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
 8049241:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
 8049244:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 8049247:	01 d0                	add    eax,edx
 8049249:	0f b6 00             	movzx  eax,BYTE PTR [eax]
 804924c:	84 c0                	test   al,al
 804924e:	75 ed                	jne    804923d <strlen+0x41>
 8049250:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 8049253:	89 ec                	mov    esp,ebp
 8049255:	50                   	push   eax
 8049256:	53                   	push   ebx
 8049257:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 804925d:	8b 03                	mov    eax,DWORD PTR [ebx]
 804925f:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 8049263:	83 c3 04             	add    ebx,0x4
 8049266:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 804926c:	5b                   	pop    ebx
 804926d:	58                   	pop    eax
 804926e:	5d                   	pop    ebp
 804926f:	50                   	push   eax
 8049270:	53                   	push   ebx
 8049271:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049277:	8b 03                	mov    eax,DWORD PTR [ebx]
 8049279:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 804927d:	83 c3 04             	add    ebx,0x4
 8049280:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049286:	5b                   	pop    ebx
 8049287:	58                   	pop    eax
 8049288:	c3                   	ret

08049289 <read_random>:
 8049289:	50                   	push   eax
 804928a:	53                   	push   ebx
 804928b:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 804928f:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049295:	83 eb 04             	sub    ebx,0x4
 8049298:	89 03                	mov    DWORD PTR [ebx],eax
 804929a:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80492a0:	5b                   	pop    ebx
 80492a1:	58                   	pop    eax
 80492a2:	55                   	push   ebp
 80492a3:	50                   	push   eax
 80492a4:	53                   	push   ebx
 80492a5:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 80492a9:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80492af:	83 eb 04             	sub    ebx,0x4
 80492b2:	89 03                	mov    DWORD PTR [ebx],eax
 80492b4:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80492ba:	5b                   	pop    ebx
 80492bb:	58                   	pop    eax
 80492bc:	89 e5                	mov    ebp,esp
 80492be:	83 ec 08             	sub    esp,0x8
 80492c1:	b8 08 a0 04 08       	mov    eax,0x804a008
 80492c6:	6a 00                	push   0x0
 80492c8:	6a 00                	push   0x0
 80492ca:	50                   	push   eax
 80492cb:	6a 05                	push   0x5
 80492cd:	e8 a4 fe ff ff       	call   8049176 <syscall3>
 80492d2:	83 c4 10             	add    esp,0x10
 80492d5:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
 80492d8:	8d 55 f8             	lea    edx,[ebp-0x8]
 80492db:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 80492de:	6a 04                	push   0x4
 80492e0:	52                   	push   edx
 80492e1:	50                   	push   eax
 80492e2:	6a 03                	push   0x3
 80492e4:	e8 8d fe ff ff       	call   8049176 <syscall3>
 80492e9:	83 c4 10             	add    esp,0x10
 80492ec:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 80492ef:	6a 00                	push   0x0
 80492f1:	6a 00                	push   0x0
 80492f3:	50                   	push   eax
 80492f4:	6a 06                	push   0x6
 80492f6:	e8 7b fe ff ff       	call   8049176 <syscall3>
 80492fb:	83 c4 10             	add    esp,0x10
 80492fe:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
 8049301:	89 ec                	mov    esp,ebp
 8049303:	50                   	push   eax
 8049304:	53                   	push   ebx
 8049305:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 804930b:	8b 03                	mov    eax,DWORD PTR [ebx]
 804930d:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 8049311:	83 c3 04             	add    ebx,0x4
 8049314:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 804931a:	5b                   	pop    ebx
 804931b:	58                   	pop    eax
 804931c:	5d                   	pop    ebp
 804931d:	50                   	push   eax
 804931e:	53                   	push   ebx
 804931f:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049325:	8b 03                	mov    eax,DWORD PTR [ebx]
 8049327:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 804932b:	83 c3 04             	add    ebx,0x4
 804932e:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049334:	5b                   	pop    ebx
 8049335:	58                   	pop    eax
 8049336:	c3                   	ret

08049337 <fgets>:
 8049337:	50                   	push   eax
 8049338:	53                   	push   ebx
 8049339:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 804933d:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049343:	83 eb 04             	sub    ebx,0x4
 8049346:	89 03                	mov    DWORD PTR [ebx],eax
 8049348:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 804934e:	5b                   	pop    ebx
 804934f:	58                   	pop    eax
 8049350:	55                   	push   ebp
 8049351:	50                   	push   eax
 8049352:	53                   	push   ebx
 8049353:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 8049357:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 804935d:	83 eb 04             	sub    ebx,0x4
 8049360:	89 03                	mov    DWORD PTR [ebx],eax
 8049362:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049368:	5b                   	pop    ebx
 8049369:	58                   	pop    eax
 804936a:	89 e5                	mov    ebp,esp
 804936c:	83 ec 08             	sub    esp,0x8
 804936f:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
 8049376:	eb 39                	jmp    80493b1 <fgets+0x7a>
 8049378:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
 804937b:	8b 45 10             	mov    eax,DWORD PTR [ebp+0x10]
 804937e:	6a 01                	push   0x1
 8049380:	52                   	push   edx
 8049381:	50                   	push   eax
 8049382:	6a 03                	push   0x3
 8049384:	e8 ed fd ff ff       	call   8049176 <syscall3>
 8049389:	83 c4 10             	add    esp,0x10
 804938c:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
 804938f:	83 7d f8 00          	cmp    DWORD PTR [ebp-0x8],0x0
 8049393:	7e 27                	jle    80493bc <fgets+0x85>
 8049395:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 8049398:	0f b6 00             	movzx  eax,BYTE PTR [eax]
 804939b:	84 c0                	test   al,al
 804939d:	74 1d                	je     80493bc <fgets+0x85>
 804939f:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 80493a2:	0f b6 00             	movzx  eax,BYTE PTR [eax]
 80493a5:	3c 0a                	cmp    al,0xa
 80493a7:	74 13                	je     80493bc <fgets+0x85>
 80493a9:	83 45 08 01          	add    DWORD PTR [ebp+0x8],0x1
 80493ad:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
 80493b1:	8b 45 0c             	mov    eax,DWORD PTR [ebp+0xc]
 80493b4:	83 e8 01             	sub    eax,0x1
 80493b7:	39 45 fc             	cmp    DWORD PTR [ebp-0x4],eax
 80493ba:	7c bc                	jl     8049378 <fgets+0x41>
 80493bc:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 80493bf:	c6 00 00             	mov    BYTE PTR [eax],0x0
 80493c2:	90                   	nop
 80493c3:	89 ec                	mov    esp,ebp
 80493c5:	50                   	push   eax
 80493c6:	53                   	push   ebx
 80493c7:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80493cd:	8b 03                	mov    eax,DWORD PTR [ebx]
 80493cf:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 80493d3:	83 c3 04             	add    ebx,0x4
 80493d6:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80493dc:	5b                   	pop    ebx
 80493dd:	58                   	pop    eax
 80493de:	5d                   	pop    ebp
 80493df:	50                   	push   eax
 80493e0:	53                   	push   ebx
 80493e1:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80493e7:	8b 03                	mov    eax,DWORD PTR [ebx]
 80493e9:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 80493ed:	83 c3 04             	add    ebx,0x4
 80493f0:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80493f6:	5b                   	pop    ebx
 80493f7:	58                   	pop    eax
 80493f8:	c3                   	ret

080493f9 <load_flag>:
 80493f9:	50                   	push   eax
 80493fa:	53                   	push   ebx
 80493fb:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 80493ff:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049405:	83 eb 04             	sub    ebx,0x4
 8049408:	89 03                	mov    DWORD PTR [ebx],eax
 804940a:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049410:	5b                   	pop    ebx
 8049411:	58                   	pop    eax
 8049412:	55                   	push   ebp
 8049413:	50                   	push   eax
 8049414:	53                   	push   ebx
 8049415:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 8049419:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 804941f:	83 eb 04             	sub    ebx,0x4
 8049422:	89 03                	mov    DWORD PTR [ebx],eax
 8049424:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 804942a:	5b                   	pop    ebx
 804942b:	58                   	pop    eax
 804942c:	89 e5                	mov    ebp,esp
 804942e:	83 ec 0c             	sub    esp,0xc
 8049431:	b8 15 a0 04 08       	mov    eax,0x804a015
 8049436:	6a 00                	push   0x0
 8049438:	6a 00                	push   0x0
 804943a:	50                   	push   eax
 804943b:	6a 05                	push   0x5
 804943d:	e8 34 fd ff ff       	call   8049176 <syscall3>
 8049442:	83 c4 10             	add    esp,0x10
 8049445:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
 8049448:	c7 45 fc 10 04 00 00 	mov    DWORD PTR [ebp-0x4],0x410
 804944f:	8b 55 fc             	mov    edx,DWORD PTR [ebp-0x4]
 8049452:	b9 40 d0 04 08       	mov    ecx,0x804d040
 8049457:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
 804945a:	52                   	push   edx
 804945b:	51                   	push   ecx
 804945c:	50                   	push   eax
 804945d:	6a 03                	push   0x3
 804945f:	e8 12 fd ff ff       	call   8049176 <syscall3>
 8049464:	83 c4 10             	add    esp,0x10
 8049467:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
 804946a:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
 804946d:	29 45 fc             	sub    DWORD PTR [ebp-0x4],eax
 8049470:	83 7d f4 00          	cmp    DWORD PTR [ebp-0xc],0x0
 8049474:	7e 08                	jle    804947e <load_flag+0x85>
 8049476:	83 7d fc 00          	cmp    DWORD PTR [ebp-0x4],0x0
 804947a:	75 d3                	jne    804944f <load_flag+0x56>
 804947c:	eb 01                	jmp    804947f <load_flag+0x86>
 804947e:	90                   	nop
 804947f:	c6 05 50 d4 04 08 00 	mov    BYTE PTR ds:0x804d450,0x0
 8049486:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
 8049489:	6a 00                	push   0x0
 804948b:	6a 00                	push   0x0
 804948d:	50                   	push   eax
 804948e:	6a 06                	push   0x6
 8049490:	e8 e1 fc ff ff       	call   8049176 <syscall3>
 8049495:	83 c4 10             	add    esp,0x10
 8049498:	90                   	nop
 8049499:	89 ec                	mov    esp,ebp
 804949b:	50                   	push   eax
 804949c:	53                   	push   ebx
 804949d:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80494a3:	8b 03                	mov    eax,DWORD PTR [ebx]
 80494a5:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 80494a9:	83 c3 04             	add    ebx,0x4
 80494ac:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80494b2:	5b                   	pop    ebx
 80494b3:	58                   	pop    eax
 80494b4:	5d                   	pop    ebp
 80494b5:	50                   	push   eax
 80494b6:	53                   	push   ebx
 80494b7:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80494bd:	8b 03                	mov    eax,DWORD PTR [ebx]
 80494bf:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 80494c3:	83 c3 04             	add    ebx,0x4
 80494c6:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80494cc:	5b                   	pop    ebx
 80494cd:	58                   	pop    eax
 80494ce:	c3                   	ret

080494cf <encrypt_flag>:
 80494cf:	50                   	push   eax
 80494d0:	53                   	push   ebx
 80494d1:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 80494d5:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80494db:	83 eb 04             	sub    ebx,0x4
 80494de:	89 03                	mov    DWORD PTR [ebx],eax
 80494e0:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80494e6:	5b                   	pop    ebx
 80494e7:	58                   	pop    eax
 80494e8:	55                   	push   ebp
 80494e9:	50                   	push   eax
 80494ea:	53                   	push   ebx
 80494eb:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 80494ef:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80494f5:	83 eb 04             	sub    ebx,0x4
 80494f8:	89 03                	mov    DWORD PTR [ebx],eax
 80494fa:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049500:	5b                   	pop    ebx
 8049501:	58                   	pop    eax
 8049502:	89 e5                	mov    ebp,esp
 8049504:	83 ec 10             	sub    esp,0x10
 8049507:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
 804950e:	e9 aa 00 00 00       	jmp    80495bd <encrypt_flag+0xee>
 8049513:	e8 71 fd ff ff       	call   8049289 <read_random>
 8049518:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
 804951b:	8d 0c 10             	lea    ecx,[eax+edx*1]
 804951e:	ba fd c0 0f fc       	mov    edx,0xfc0fc0fd
 8049523:	89 c8                	mov    eax,ecx
 8049525:	f7 e2                	mul    edx
 8049527:	89 d0                	mov    eax,edx
 8049529:	c1 e8 0a             	shr    eax,0xa
 804952c:	69 d0 10 04 00 00    	imul   edx,eax,0x410
 8049532:	89 c8                	mov    eax,ecx
 8049534:	29 d0                	sub    eax,edx
 8049536:	83 c0 01             	add    eax,0x1
 8049539:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
 804953c:	e8 48 fd ff ff       	call   8049289 <read_random>
 8049541:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
 8049544:	8d 0c 10             	lea    ecx,[eax+edx*1]
 8049547:	ba fd c0 0f fc       	mov    edx,0xfc0fc0fd
 804954c:	89 c8                	mov    eax,ecx
 804954e:	f7 e2                	mul    edx
 8049550:	89 d0                	mov    eax,edx
 8049552:	c1 e8 0a             	shr    eax,0xa
 8049555:	69 d0 10 04 00 00    	imul   edx,eax,0x410
 804955b:	89 c8                	mov    eax,ecx
 804955d:	29 d0                	sub    eax,edx
 804955f:	83 c0 01             	add    eax,0x1
 8049562:	89 45 f4             	mov    DWORD PTR [ebp-0xc],eax
 8049565:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
 8049568:	05 40 d0 04 08       	add    eax,0x804d040
 804956d:	0f b6 00             	movzx  eax,BYTE PTR [eax]
 8049570:	3c 0a                	cmp    al,0xa
 8049572:	74 44                	je     80495b8 <encrypt_flag+0xe9>
 8049574:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
 8049577:	05 40 d0 04 08       	add    eax,0x804d040
 804957c:	0f b6 00             	movzx  eax,BYTE PTR [eax]
 804957f:	3c 0a                	cmp    al,0xa
 8049581:	74 35                	je     80495b8 <encrypt_flag+0xe9>
 8049583:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
 8049586:	05 40 d0 04 08       	add    eax,0x804d040
 804958b:	0f b6 00             	movzx  eax,BYTE PTR [eax]
 804958e:	88 45 f3             	mov    BYTE PTR [ebp-0xd],al
 8049591:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
 8049594:	05 40 d0 04 08       	add    eax,0x804d040
 8049599:	0f b6 00             	movzx  eax,BYTE PTR [eax]
 804959c:	8b 55 f8             	mov    edx,DWORD PTR [ebp-0x8]
 804959f:	81 c2 40 d0 04 08    	add    edx,0x804d040
 80495a5:	88 02                	mov    BYTE PTR [edx],al
 80495a7:	8b 45 f4             	mov    eax,DWORD PTR [ebp-0xc]
 80495aa:	8d 90 40 d0 04 08    	lea    edx,[eax+0x804d040]
 80495b0:	0f b6 45 f3          	movzx  eax,BYTE PTR [ebp-0xd]
 80495b4:	88 02                	mov    BYTE PTR [edx],al
 80495b6:	eb 01                	jmp    80495b9 <encrypt_flag+0xea>
 80495b8:	90                   	nop
 80495b9:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
 80495bd:	83 7d fc 13          	cmp    DWORD PTR [ebp-0x4],0x13
 80495c1:	0f 8e 4c ff ff ff    	jle    8049513 <encrypt_flag+0x44>
 80495c7:	90                   	nop
 80495c8:	90                   	nop
 80495c9:	89 ec                	mov    esp,ebp
 80495cb:	50                   	push   eax
 80495cc:	53                   	push   ebx
 80495cd:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80495d3:	8b 03                	mov    eax,DWORD PTR [ebx]
 80495d5:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 80495d9:	83 c3 04             	add    ebx,0x4
 80495dc:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80495e2:	5b                   	pop    ebx
 80495e3:	58                   	pop    eax
 80495e4:	5d                   	pop    ebp
 80495e5:	50                   	push   eax
 80495e6:	53                   	push   ebx
 80495e7:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80495ed:	8b 03                	mov    eax,DWORD PTR [ebx]
 80495ef:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 80495f3:	83 c3 04             	add    ebx,0x4
 80495f6:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80495fc:	5b                   	pop    ebx
 80495fd:	58                   	pop    eax
 80495fe:	c3                   	ret

080495ff <print_flag>:
 80495ff:	50                   	push   eax
 8049600:	53                   	push   ebx
 8049601:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 8049605:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 804960b:	83 eb 04             	sub    ebx,0x4
 804960e:	89 03                	mov    DWORD PTR [ebx],eax
 8049610:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049616:	5b                   	pop    ebx
 8049617:	58                   	pop    eax
 8049618:	55                   	push   ebp
 8049619:	50                   	push   eax
 804961a:	53                   	push   ebx
 804961b:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 804961f:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049625:	83 eb 04             	sub    ebx,0x4
 8049628:	89 03                	mov    DWORD PTR [ebx],eax
 804962a:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049630:	5b                   	pop    ebx
 8049631:	58                   	pop    eax
 8049632:	89 e5                	mov    ebp,esp
 8049634:	68 40 d0 04 08       	push   0x804d040
 8049639:	e8 be fb ff ff       	call   80491fc <strlen>
 804963e:	83 c4 04             	add    esp,0x4
 8049641:	89 c2                	mov    edx,eax
 8049643:	b8 40 d0 04 08       	mov    eax,0x804d040
 8049648:	52                   	push   edx
 8049649:	50                   	push   eax
 804964a:	6a 01                	push   0x1
 804964c:	6a 04                	push   0x4
 804964e:	e8 23 fb ff ff       	call   8049176 <syscall3>
 8049653:	83 c4 10             	add    esp,0x10
 8049656:	90                   	nop
 8049657:	89 ec                	mov    esp,ebp
 8049659:	50                   	push   eax
 804965a:	53                   	push   ebx
 804965b:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049661:	8b 03                	mov    eax,DWORD PTR [ebx]
 8049663:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 8049667:	83 c3 04             	add    ebx,0x4
 804966a:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049670:	5b                   	pop    ebx
 8049671:	58                   	pop    eax
 8049672:	5d                   	pop    ebp
 8049673:	50                   	push   eax
 8049674:	53                   	push   ebx
 8049675:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 804967b:	8b 03                	mov    eax,DWORD PTR [ebx]
 804967d:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 8049681:	83 c3 04             	add    ebx,0x4
 8049684:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 804968a:	5b                   	pop    ebx
 804968b:	58                   	pop    eax
 804968c:	c3                   	ret

0804968d <read_passwd>:
 804968d:	50                   	push   eax
 804968e:	53                   	push   ebx
 804968f:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 8049693:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049699:	83 eb 04             	sub    ebx,0x4
 804969c:	89 03                	mov    DWORD PTR [ebx],eax
 804969e:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80496a4:	5b                   	pop    ebx
 80496a5:	58                   	pop    eax
 80496a6:	55                   	push   ebp
 80496a7:	50                   	push   eax
 80496a8:	53                   	push   ebx
 80496a9:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 80496ad:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80496b3:	83 eb 04             	sub    ebx,0x4
 80496b6:	89 03                	mov    DWORD PTR [ebx],eax
 80496b8:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80496be:	5b                   	pop    ebx
 80496bf:	58                   	pop    eax
 80496c0:	89 e5                	mov    ebp,esp
 80496c2:	83 ec 64             	sub    esp,0x64
 80496c5:	b8 20 a0 04 08       	mov    eax,0x804a020
 80496ca:	6a 0a                	push   0xa
 80496cc:	50                   	push   eax
 80496cd:	6a 01                	push   0x1
 80496cf:	6a 04                	push   0x4
 80496d1:	e8 a0 fa ff ff       	call   8049176 <syscall3>
 80496d6:	83 c4 10             	add    esp,0x10
 80496d9:	6a 00                	push   0x0
 80496db:	68 00 01 00 00       	push   0x100
 80496e0:	8d 45 9c             	lea    eax,[ebp-0x64]
 80496e3:	50                   	push   eax
 80496e4:	e8 4e fc ff ff       	call   8049337 <fgets>
 80496e9:	83 c4 0c             	add    esp,0xc
 80496ec:	8d 45 9c             	lea    eax,[ebp-0x64]
 80496ef:	8b 00                	mov    eax,DWORD PTR [eax]
 80496f1:	89 ec                	mov    esp,ebp
 80496f3:	50                   	push   eax
 80496f4:	53                   	push   ebx
 80496f5:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80496fb:	8b 03                	mov    eax,DWORD PTR [ebx]
 80496fd:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 8049701:	83 c3 04             	add    ebx,0x4
 8049704:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 804970a:	5b                   	pop    ebx
 804970b:	58                   	pop    eax
 804970c:	5d                   	pop    ebp
 804970d:	50                   	push   eax
 804970e:	53                   	push   ebx
 804970f:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049715:	8b 03                	mov    eax,DWORD PTR [ebx]
 8049717:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 804971b:	83 c3 04             	add    ebx,0x4
 804971e:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049724:	5b                   	pop    ebx
 8049725:	58                   	pop    eax
 8049726:	c3                   	ret

08049727 <start>:
 8049727:	50                   	push   eax
 8049728:	53                   	push   ebx
 8049729:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 804972d:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049733:	83 eb 04             	sub    ebx,0x4
 8049736:	89 03                	mov    DWORD PTR [ebx],eax
 8049738:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 804973e:	5b                   	pop    ebx
 804973f:	58                   	pop    eax
 8049740:	55                   	push   ebp
 8049741:	50                   	push   eax
 8049742:	53                   	push   ebx
 8049743:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 8049747:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 804974d:	83 eb 04             	sub    ebx,0x4
 8049750:	89 03                	mov    DWORD PTR [ebx],eax
 8049752:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049758:	5b                   	pop    ebx
 8049759:	58                   	pop    eax
 804975a:	89 e5                	mov    ebp,esp
 804975c:	83 ec 04             	sub    esp,0x4
 804975f:	e8 29 ff ff ff       	call   804968d <read_passwd>
 8049764:	89 45 fc             	mov    DWORD PTR [ebp-0x4],eax
 8049767:	b8 2b a0 04 08       	mov    eax,0x804a02b
 804976c:	6a 0b                	push   0xb
 804976e:	50                   	push   eax
 804976f:	6a 01                	push   0x1
 8049771:	6a 04                	push   0x4
 8049773:	e8 fe f9 ff ff       	call   8049176 <syscall3>
 8049778:	83 c4 10             	add    esp,0x10
 804977b:	e8 79 fc ff ff       	call   80493f9 <load_flag>
 8049780:	ff 75 fc             	push   DWORD PTR [ebp-0x4]
 8049783:	e8 47 fd ff ff       	call   80494cf <encrypt_flag>
 8049788:	83 c4 04             	add    esp,0x4
 804978b:	e8 6f fe ff ff       	call   80495ff <print_flag>
 8049790:	90                   	nop
 8049791:	89 ec                	mov    esp,ebp
 8049793:	50                   	push   eax
 8049794:	53                   	push   ebx
 8049795:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 804979b:	8b 03                	mov    eax,DWORD PTR [ebx]
 804979d:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 80497a1:	83 c3 04             	add    ebx,0x4
 80497a4:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80497aa:	5b                   	pop    ebx
 80497ab:	58                   	pop    eax
 80497ac:	5d                   	pop    ebp
 80497ad:	50                   	push   eax
 80497ae:	53                   	push   ebx
 80497af:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80497b5:	8b 03                	mov    eax,DWORD PTR [ebx]
 80497b7:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 80497bb:	83 c3 04             	add    ebx,0x4
 80497be:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80497c4:	5b                   	pop    ebx
 80497c5:	58                   	pop    eax
 80497c6:	c3                   	ret

080497c7 <cleanup_flag>:
 80497c7:	50                   	push   eax
 80497c8:	53                   	push   ebx
 80497c9:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 80497cd:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80497d3:	83 eb 04             	sub    ebx,0x4
 80497d6:	89 03                	mov    DWORD PTR [ebx],eax
 80497d8:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80497de:	5b                   	pop    ebx
 80497df:	58                   	pop    eax
 80497e0:	55                   	push   ebp
 80497e1:	50                   	push   eax
 80497e2:	53                   	push   ebx
 80497e3:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 80497e7:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80497ed:	83 eb 04             	sub    ebx,0x4
 80497f0:	89 03                	mov    DWORD PTR [ebx],eax
 80497f2:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 80497f8:	5b                   	pop    ebx
 80497f9:	58                   	pop    eax
 80497fa:	89 e5                	mov    ebp,esp
 80497fc:	83 ec 04             	sub    esp,0x4
 80497ff:	c7 45 fc 00 00 00 00 	mov    DWORD PTR [ebp-0x4],0x0
 8049806:	eb 0f                	jmp    8049817 <cleanup_flag+0x50>
 8049808:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
 804980b:	05 40 d0 04 08       	add    eax,0x804d040
 8049810:	c6 00 00             	mov    BYTE PTR [eax],0x0
 8049813:	83 45 fc 01          	add    DWORD PTR [ebp-0x4],0x1
 8049817:	81 7d fc 10 04 00 00 	cmp    DWORD PTR [ebp-0x4],0x410
 804981e:	7e e8                	jle    8049808 <cleanup_flag+0x41>
 8049820:	90                   	nop
 8049821:	90                   	nop
 8049822:	89 ec                	mov    esp,ebp
 8049824:	50                   	push   eax
 8049825:	53                   	push   ebx
 8049826:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 804982c:	8b 03                	mov    eax,DWORD PTR [ebx]
 804982e:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 8049832:	83 c3 04             	add    ebx,0x4
 8049835:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 804983b:	5b                   	pop    ebx
 804983c:	58                   	pop    eax
 804983d:	5d                   	pop    ebp
 804983e:	50                   	push   eax
 804983f:	53                   	push   ebx
 8049840:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049846:	8b 03                	mov    eax,DWORD PTR [ebx]
 8049848:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 804984c:	83 c3 04             	add    ebx,0x4
 804984f:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049855:	5b                   	pop    ebx
 8049856:	58                   	pop    eax
 8049857:	c3                   	ret

08049858 <main>:
 8049858:	50                   	push   eax
 8049859:	53                   	push   ebx
 804985a:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 804985e:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 8049864:	83 eb 04             	sub    ebx,0x4
 8049867:	89 03                	mov    DWORD PTR [ebx],eax
 8049869:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 804986f:	5b                   	pop    ebx
 8049870:	58                   	pop    eax
 8049871:	55                   	push   ebp
 8049872:	50                   	push   eax
 8049873:	53                   	push   ebx
 8049874:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
 8049878:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 804987e:	83 eb 04             	sub    ebx,0x4
 8049881:	89 03                	mov    DWORD PTR [ebx],eax
 8049883:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049889:	5b                   	pop    ebx
 804988a:	58                   	pop    eax
 804988b:	89 e5                	mov    ebp,esp
 804988d:	53                   	push   ebx
 804988e:	83 ec 0c             	sub    esp,0xc
 8049891:	e8 aa f7 ff ff       	call   8049040 <geteuid@plt>
 8049896:	89 c3                	mov    ebx,eax
 8049898:	e8 a3 f7 ff ff       	call   8049040 <geteuid@plt>
 804989d:	53                   	push   ebx
 804989e:	50                   	push   eax
 804989f:	e8 ac f7 ff ff       	call   8049050 <setreuid@plt>
 80498a4:	83 c4 08             	add    esp,0x8
 80498a7:	b8 c7 97 04 08       	mov    eax,0x80497c7
 80498ac:	35 ef be ad de       	xor    eax,0xdeadbeef
 80498b1:	89 45 f0             	mov    DWORD PTR [ebp-0x10],eax
 80498b4:	c7 45 f4 00 00 00 00 	mov    DWORD PTR [ebp-0xc],0x0
 80498bb:	e8 67 fe ff ff       	call   8049727 <start>
 80498c0:	8d 45 f0             	lea    eax,[ebp-0x10]
 80498c3:	89 45 f8             	mov    DWORD PTR [ebp-0x8],eax
 80498c6:	eb 10                	jmp    80498d8 <main+0x80>
 80498c8:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
 80498cb:	8b 00                	mov    eax,DWORD PTR [eax]
 80498cd:	35 ef be ad de       	xor    eax,0xdeadbeef
 80498d2:	ff d0                	call   eax
 80498d4:	83 45 f8 04          	add    DWORD PTR [ebp-0x8],0x4
 80498d8:	8b 45 f8             	mov    eax,DWORD PTR [ebp-0x8]
 80498db:	8b 00                	mov    eax,DWORD PTR [eax]
 80498dd:	85 c0                	test   eax,eax
 80498df:	75 e7                	jne    80498c8 <main+0x70>
 80498e1:	b8 00 00 00 00       	mov    eax,0x0
 80498e6:	8b 5d fc             	mov    ebx,DWORD PTR [ebp-0x4]
 80498e9:	89 ec                	mov    esp,ebp
 80498eb:	50                   	push   eax
 80498ec:	53                   	push   ebx
 80498ed:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 80498f3:	8b 03                	mov    eax,DWORD PTR [ebx]
 80498f5:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 80498f9:	83 c3 04             	add    ebx,0x4
 80498fc:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 8049902:	5b                   	pop    ebx
 8049903:	58                   	pop    eax
 8049904:	5d                   	pop    ebp
 8049905:	50                   	push   eax
 8049906:	53                   	push   ebx
 8049907:	8b 1d 14 c0 04 08    	mov    ebx,DWORD PTR ds:0x804c014
 804990d:	8b 03                	mov    eax,DWORD PTR [ebx]
 804990f:	89 44 24 08          	mov    DWORD PTR [esp+0x8],eax
 8049913:	83 c3 04             	add    ebx,0x4
 8049916:	89 1d 14 c0 04 08    	mov    DWORD PTR ds:0x804c014,ebx
 804991c:	5b                   	pop    ebx
 804991d:	58                   	pop    eax
 804991e:	c3                   	ret

Disassembly of section .fini:

08049920 <_fini>:
 8049920:	53                   	push   ebx
 8049921:	83 ec 08             	sub    esp,0x8
 8049924:	e8 87 f7 ff ff       	call   80490b0 <__x86.get_pc_thunk.bx>
 8049929:	81 c3 cb 26 00 00    	add    ebx,0x26cb
 804992f:	83 c4 08             	add    esp,0x8
 8049932:	5b                   	pop    ebx
 8049933:	c3                   	ret
