                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler 
                                      3 ; Version 4.4.0 #14620 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module uart1
                                      6 	.optsdcc -mstm8
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _UART1_GetFlagStatus
                                     12 	.globl _UART1_SendData8
                                     13 	.globl _UART1_ReceiveData8
                                     14 	.globl _UART1_ITConfig
                                     15 	.globl _UART1_Cmd
                                     16 	.globl _UART1_Init
                                     17 	.globl _UART1_DeInit
                                     18 	.globl _init_uart1
                                     19 	.globl _putchar
                                     20 	.globl _getchar
                                     21 ;--------------------------------------------------------
                                     22 ; ram data
                                     23 ;--------------------------------------------------------
                                     24 	.area DATA
                                     25 ;--------------------------------------------------------
                                     26 ; ram data
                                     27 ;--------------------------------------------------------
                                     28 	.area INITIALIZED
                                     29 ;--------------------------------------------------------
                                     30 ; absolute external ram data
                                     31 ;--------------------------------------------------------
                                     32 	.area DABS (ABS)
                                     33 
                                     34 ; default segment ordering for linker
                                     35 	.area HOME
                                     36 	.area GSINIT
                                     37 	.area GSFINAL
                                     38 	.area CONST
                                     39 	.area INITIALIZER
                                     40 	.area CODE
                                     41 
                                     42 ;--------------------------------------------------------
                                     43 ; global & static initialisations
                                     44 ;--------------------------------------------------------
                                     45 	.area HOME
                                     46 	.area GSINIT
                                     47 	.area GSFINAL
                                     48 	.area GSINIT
                                     49 ;--------------------------------------------------------
                                     50 ; Home
                                     51 ;--------------------------------------------------------
                                     52 	.area HOME
                                     53 	.area HOME
                                     54 ;--------------------------------------------------------
                                     55 ; code
                                     56 ;--------------------------------------------------------
                                     57 	.area CODE
                                     58 ;	src/uart1.c: 13: void init_uart1(void)
                                     59 ; genLabel
                                     60 ;	-----------------------------------------
                                     61 ;	 function init_uart1
                                     62 ;	-----------------------------------------
                                     63 ;	Register assignment is optimal.
                                     64 ;	Stack space usage: 0 bytes.
      008327                         65 _init_uart1:
                                     66 ;	src/uart1.c: 15: UART1_DeInit();
                                     67 ; genCall
      008327 CD 85 8C         [ 4]   68 	call	_UART1_DeInit
                                     69 ;	src/uart1.c: 17: UART1_Init((uint32_t) 115200,       // - BaudRate = 115200 baud  
                                     70 ; genIPush
      00832A 4B 0C            [ 1]   71 	push	#0x0c
                                     72 ; genIPush
      00832C 4B 80            [ 1]   73 	push	#0x80
                                     74 ; genIPush
      00832E 4B 00            [ 1]   75 	push	#0x00
                                     76 ; genIPush
      008330 4B 00            [ 1]   77 	push	#0x00
                                     78 ; genIPush
      008332 4B 00            [ 1]   79 	push	#0x00
                                     80 ; genIPush
      008334 4B 00            [ 1]   81 	push	#0x00
      008336 4B C2            [ 1]   82 	push	#0xc2
      008338 4B 01            [ 1]   83 	push	#0x01
      00833A 4B 00            [ 1]   84 	push	#0x00
                                     85 ; genCall
      00833C CD 87 DA         [ 4]   86 	call	_UART1_Init
                                     87 ;	src/uart1.c: 24: UART1_Cmd(ENABLE);
                                     88 ; genSend
      00833F A6 01            [ 1]   89 	ld	a, #0x01
                                     90 ; genCall
      008341 CD 87 BE         [ 4]   91 	call	_UART1_Cmd
                                     92 ;	src/uart1.c: 25: UART1_ITConfig(UART1_IT_RXNE, ENABLE);
                                     93 ; genSend
      008344 A6 01            [ 1]   94 	ld	a, #0x01
                                     95 ; genSend
      008346 AE 02 55         [ 2]   96 	ldw	x, #0x0255
                                     97 ; genCall
      008349 CC 84 7E         [ 2]   98 	jp	_UART1_ITConfig
                                     99 ; genLabel
      00834C                        100 00101$:
                                    101 ;	src/uart1.c: 26: }
                                    102 ; genEndFunction
      00834C 81               [ 4]  103 	ret
                                    104 ;	src/uart1.c: 29: PUTCHAR_PROTOTYPE {
                                    105 ; genLabel
                                    106 ;	-----------------------------------------
                                    107 ;	 function putchar
                                    108 ;	-----------------------------------------
                                    109 ;	Register assignment is optimal.
                                    110 ;	Stack space usage: 0 bytes.
      00834D                        111 _putchar:
                                    112 ; genReceive
                                    113 ;	src/uart1.c: 31: UART1_SendData8(c);
                                    114 ; genCast
                                    115 ; genAssign
      00834D 9F               [ 1]  116 	ld	a, xl
                                    117 ; genSend
      00834E 89               [ 2]  118 	pushw	x
                                    119 ; genCall
      00834F CD 85 88         [ 4]  120 	call	_UART1_SendData8
      008352 85               [ 2]  121 	popw	x
                                    122 ;	src/uart1.c: 33: while (UART1_GetFlagStatus(UART1_FLAG_TXE) == RESET){
                                    123 ; genLabel
      008353                        124 00101$:
                                    125 ; genSend
      008353 89               [ 2]  126 	pushw	x
      008354 AE 00 80         [ 2]  127 	ldw	x, #0x0080
                                    128 ; genCall
      008357 CD 83 FE         [ 4]  129 	call	_UART1_GetFlagStatus
      00835A 85               [ 2]  130 	popw	x
                                    131 ; genIfx
      00835B 4D               [ 1]  132 	tnz	a
      00835C 26 03            [ 1]  133 	jrne	00120$
      00835E CC 83 53         [ 2]  134 	jp	00101$
      008361                        135 00120$:
                                    136 ;	src/uart1.c: 36: return (c);
                                    137 ; genReturn
                                    138 ; genLabel
      008361                        139 00104$:
                                    140 ;	src/uart1.c: 37: }
                                    141 ; genEndFunction
      008361 81               [ 4]  142 	ret
                                    143 ;	src/uart1.c: 44: GETCHAR_PROTOTYPE {
                                    144 ; genLabel
                                    145 ;	-----------------------------------------
                                    146 ;	 function getchar
                                    147 ;	-----------------------------------------
                                    148 ;	Register assignment is optimal.
                                    149 ;	Stack space usage: 0 bytes.
      008362                        150 _getchar:
                                    151 ;	src/uart1.c: 51: while (UART1_GetFlagStatus(UART1_FLAG_RXNE) == RESET) {
                                    152 ; genLabel
      008362                        153 00101$:
                                    154 ; genSend
      008362 AE 00 20         [ 2]  155 	ldw	x, #0x0020
                                    156 ; genCall
      008365 CD 83 FE         [ 4]  157 	call	_UART1_GetFlagStatus
                                    158 ; genIfx
      008368 4D               [ 1]  159 	tnz	a
      008369 26 03            [ 1]  160 	jrne	00120$
      00836B CC 83 62         [ 2]  161 	jp	00101$
      00836E                        162 00120$:
                                    163 ;	src/uart1.c: 54: c = UART1_ReceiveData8();
                                    164 ; genCall
      00836E CD 85 1E         [ 4]  165 	call	_UART1_ReceiveData8
                                    166 ; genCast
                                    167 ; genAssign
      008371 5F               [ 1]  168 	clrw	x
                                    169 ;	src/uart1.c: 55: return (c);
                                    170 ; genReturn
      008372 97               [ 1]  171 	ld	xl, a
                                    172 ; genLabel
      008373                        173 00104$:
                                    174 ;	src/uart1.c: 56: }
                                    175 ; genEndFunction
      008373 81               [ 4]  176 	ret
                                    177 	.area CODE
                                    178 	.area CONST
                                    179 	.area INITIALIZER
                                    180 	.area CABS (ABS)
