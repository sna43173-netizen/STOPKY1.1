                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler 
                                      3 ; Version 4.4.0 #14620 (Linux)
                                      4 ;--------------------------------------------------------
                                      5 	.module main
                                      6 	.optsdcc -mstm8
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _main
                                     12 	.globl _puts
                                     13 	.globl _printf
                                     14 	.globl _init_uart1
                                     15 	.globl _milis
                                     16 	.globl _init_milis
                                     17 	.globl _GPIO_ReadInputPin
                                     18 	.globl _GPIO_WriteLow
                                     19 	.globl _GPIO_WriteHigh
                                     20 	.globl _GPIO_Init
                                     21 	.globl _CLK_HSIPrescalerConfig
                                     22 	.globl _init
                                     23 ;--------------------------------------------------------
                                     24 ; ram data
                                     25 ;--------------------------------------------------------
                                     26 	.area DATA
                                     27 ;--------------------------------------------------------
                                     28 ; ram data
                                     29 ;--------------------------------------------------------
                                     30 	.area INITIALIZED
                                     31 ;--------------------------------------------------------
                                     32 ; Stack segment in internal ram
                                     33 ;--------------------------------------------------------
                                     34 	.area SSEG
      008FCA                         35 __start__stack:
      008FCA                         36 	.ds	1
                                     37 
                                     38 ;--------------------------------------------------------
                                     39 ; absolute external ram data
                                     40 ;--------------------------------------------------------
                                     41 	.area DABS (ABS)
                                     42 
                                     43 ; default segment ordering for linker
                                     44 	.area HOME
                                     45 	.area GSINIT
                                     46 	.area GSFINAL
                                     47 	.area CONST
                                     48 	.area INITIALIZER
                                     49 	.area CODE
                                     50 
                                     51 ;--------------------------------------------------------
                                     52 ; interrupt vector
                                     53 ;--------------------------------------------------------
                                     54 	.area HOME
      008000                         55 __interrupt_vect:
      008000 82 00 80 6F             56 	int s_GSINIT ; reset
      008004 82 00 82 F4             57 	int _TRAP_IRQHandler ; trap
      008008 82 00 82 F5             58 	int _TLI_IRQHandler ; int0
      00800C 82 00 82 F6             59 	int _AWU_IRQHandler ; int1
      008010 82 00 82 F7             60 	int _CLK_IRQHandler ; int2
      008014 82 00 82 F8             61 	int _EXTI_PORTA_IRQHandler ; int3
      008018 82 00 82 F9             62 	int _EXTI_PORTB_IRQHandler ; int4
      00801C 82 00 82 FA             63 	int _EXTI_PORTC_IRQHandler ; int5
      008020 82 00 82 FB             64 	int _EXTI_PORTD_IRQHandler ; int6
      008024 82 00 82 FC             65 	int _EXTI_PORTE_IRQHandler ; int7
      008028 82 00 82 FD             66 	int _CAN_RX_IRQHandler ; int8
      00802C 82 00 82 FE             67 	int _CAN_TX_IRQHandler ; int9
      008030 82 00 82 FF             68 	int _SPI_IRQHandler ; int10
      008034 82 00 83 00             69 	int _TIM1_UPD_OVF_TRG_BRK_IRQHandler ; int11
      008038 82 00 83 01             70 	int _TIM1_CAP_COM_IRQHandler ; int12
      00803C 82 00 83 02             71 	int _TIM2_UPD_OVF_BRK_IRQHandler ; int13
      008040 82 00 83 03             72 	int _TIM2_CAP_COM_IRQHandler ; int14
      008044 82 00 83 04             73 	int _TIM3_UPD_OVF_BRK_IRQHandler ; int15
      008048 82 00 83 05             74 	int _TIM3_CAP_COM_IRQHandler ; int16
      00804C 82 00 83 06             75 	int _UART1_TX_IRQHandler ; int17
      008050 82 00 83 07             76 	int _UART1_RX_IRQHandler ; int18
      008054 82 00 83 08             77 	int _I2C_IRQHandler ; int19
      008058 82 00 83 09             78 	int _UART3_TX_IRQHandler ; int20
      00805C 82 00 83 0A             79 	int _UART3_RX_IRQHandler ; int21
      008060 82 00 83 0B             80 	int _ADC2_IRQHandler ; int22
      008064 82 00 83 0C             81 	int _TIM4_UPD_OVF_IRQHandler ; int23
      008068 82 00 83 26             82 	int _EEPROM_EEC_IRQHandler ; int24
                                     83 ;--------------------------------------------------------
                                     84 ; global & static initialisations
                                     85 ;--------------------------------------------------------
                                     86 	.area HOME
                                     87 	.area GSINIT
                                     88 	.area GSFINAL
                                     89 	.area GSINIT
      00806F CD 85 DF         [ 4]   90 	call	___sdcc_external_startup
      008072 4D               [ 1]   91 	tnz	a
      008073 27 03            [ 1]   92 	jreq	__sdcc_init_data
      008075 CC 80 6C         [ 2]   93 	jp	__sdcc_program_startup
      008078                         94 __sdcc_init_data:
                                     95 ; stm8_genXINIT() start
      008078 AE 00 00         [ 2]   96 	ldw x, #l_DATA
      00807B 27 07            [ 1]   97 	jreq	00002$
      00807D                         98 00001$:
      00807D 72 4F 00 00      [ 1]   99 	clr (s_DATA - 1, x)
      008081 5A               [ 2]  100 	decw x
      008082 26 F9            [ 1]  101 	jrne	00001$
      008084                        102 00002$:
      008084 AE 00 04         [ 2]  103 	ldw	x, #l_INITIALIZER
      008087 27 09            [ 1]  104 	jreq	00004$
      008089                        105 00003$:
      008089 D6 80 D3         [ 1]  106 	ld	a, (s_INITIALIZER - 1, x)
      00808C D7 00 00         [ 1]  107 	ld	(s_INITIALIZED - 1, x), a
      00808F 5A               [ 2]  108 	decw	x
      008090 26 F7            [ 1]  109 	jrne	00003$
      008092                        110 00004$:
                                    111 ; stm8_genXINIT() end
                                    112 	.area GSFINAL
      008092 CC 80 6C         [ 2]  113 	jp	__sdcc_program_startup
                                    114 ;--------------------------------------------------------
                                    115 ; Home
                                    116 ;--------------------------------------------------------
                                    117 	.area HOME
                                    118 	.area HOME
      00806C                        119 __sdcc_program_startup:
      00806C CC 81 C8         [ 2]  120 	jp	_main
                                    121 ;	return from main will return to caller
                                    122 ;--------------------------------------------------------
                                    123 ; code
                                    124 ;--------------------------------------------------------
                                    125 	.area CODE
                                    126 ;	src/main.c: 20: void init(void)
                                    127 ; genLabel
                                    128 ;	-----------------------------------------
                                    129 ;	 function init
                                    130 ;	-----------------------------------------
                                    131 ;	Register assignment is optimal.
                                    132 ;	Stack space usage: 0 bytes.
      00819F                        133 _init:
                                    134 ;	src/main.c: 22: CLK_HSIPrescalerConfig(CLK_PRESCALER_HSIDIV1); // taktovani MCU na 16MHz
                                    135 ; genSend
      00819F 4F               [ 1]  136 	clr	a
                                    137 ; genCall
      0081A0 CD 86 26         [ 4]  138 	call	_CLK_HSIPrescalerConfig
                                    139 ;	src/main.c: 23: init_milis();
                                    140 ; genCall
      0081A3 CD 82 D3         [ 4]  141 	call	_init_milis
                                    142 ;	src/main.c: 24: init_uart1();
                                    143 ; genCall
      0081A6 CD 83 27         [ 4]  144 	call	_init_uart1
                                    145 ;	src/main.c: 26: GPIO_Init(SB_LED3_PORT, SB_LED3_PIN, GPIO_MODE_OUT_PP_LOW_SLOW);
                                    146 ; genIPush
      0081A9 4B C0            [ 1]  147 	push	#0xc0
                                    148 ; genSend
      0081AB A6 20            [ 1]  149 	ld	a, #0x20
                                    150 ; genSend
      0081AD AE 50 05         [ 2]  151 	ldw	x, #0x5005
                                    152 ; genCall
      0081B0 CD 83 74         [ 4]  153 	call	_GPIO_Init
                                    154 ;	src/main.c: 27: GPIO_Init(SB_S1_PORT, SB_S1_PIN, GPIO_MODE_IN_PU_NO_IT);
                                    155 ; genIPush
      0081B3 4B 40            [ 1]  156 	push	#0x40
                                    157 ; genSend
      0081B5 A6 40            [ 1]  158 	ld	a, #0x40
                                    159 ; genSend
      0081B7 AE 50 0F         [ 2]  160 	ldw	x, #0x500f
                                    161 ; genCall
      0081BA CD 83 74         [ 4]  162 	call	_GPIO_Init
                                    163 ;	src/main.c: 28: GPIO_Init(SB_S2_PORT, SB_S2_PIN, GPIO_MODE_IN_PU_NO_IT);
                                    164 ; genIPush
      0081BD 4B 40            [ 1]  165 	push	#0x40
                                    166 ; genSend
      0081BF A6 20            [ 1]  167 	ld	a, #0x20
                                    168 ; genSend
      0081C1 AE 50 0F         [ 2]  169 	ldw	x, #0x500f
                                    170 ; genCall
      0081C4 CD 83 74         [ 4]  171 	call	_GPIO_Init
                                    172 ; genLabel
      0081C7                        173 00101$:
                                    174 ;	src/main.c: 29: }
                                    175 ; genEndFunction
      0081C7 81               [ 4]  176 	ret
                                    177 ;	src/main.c: 32: int main(void)
                                    178 ; genLabel
                                    179 ;	-----------------------------------------
                                    180 ;	 function main
                                    181 ;	-----------------------------------------
                                    182 ;	Register assignment might be sub-optimal.
                                    183 ;	Stack space usage: 21 bytes.
      0081C8                        184 _main:
      0081C8 52 15            [ 2]  185 	sub	sp, #21
                                    186 ;	src/main.c: 34: uint32_t start = 0;
                                    187 ; genAssign
      0081CA 5F               [ 1]  188 	clrw	x
      0081CB 1F 03            [ 2]  189 	ldw	(0x03, sp), x
      0081CD 1F 01            [ 2]  190 	ldw	(0x01, sp), x
                                    191 ;	src/main.c: 36: uint32_t vypis = 0;
                                    192 ; genAssign
      0081CF 5F               [ 1]  193 	clrw	x
      0081D0 1F 07            [ 2]  194 	ldw	(0x07, sp), x
      0081D2 1F 05            [ 2]  195 	ldw	(0x05, sp), x
                                    196 ;	src/main.c: 38: int stopky = 0;
                                    197 ; genAssign
      0081D4 0F 09            [ 1]  198 	clr	(0x09, sp)
                                    199 ;	src/main.c: 40: init();
                                    200 ; genCall
      0081D6 CD 81 9F         [ 4]  201 	call	_init
                                    202 ;	src/main.c: 41: printf("Stopky READY\r\n");
                                    203 ; skipping iCode since result will be rematerialized
                                    204 ; skipping iCode since result will be rematerialized
                                    205 ; genSend
      0081D9 AE 80 95         [ 2]  206 	ldw	x, #(___str_1+0)
                                    207 ; genCall
      0081DC CD 85 C3         [ 4]  208 	call	_puts
                                    209 ;	src/main.c: 43: while(1)
                                    210 ; genLabel
      0081DF                        211 00116$:
                                    212 ;	src/main.c: 45: if(PUSH(SB_S1))
                                    213 ; genSend
      0081DF A6 40            [ 1]  214 	ld	a, #0x40
                                    215 ; genSend
      0081E1 AE 50 0F         [ 2]  216 	ldw	x, #0x500f
                                    217 ; genCall
      0081E4 CD 85 22         [ 4]  218 	call	_GPIO_ReadInputPin
                                    219 ; genIfx
      0081E7 4D               [ 1]  220 	tnz	a
      0081E8 27 03            [ 1]  221 	jreq	00169$
      0081EA CC 82 14         [ 2]  222 	jp	00105$
      0081ED                        223 00169$:
                                    224 ;	src/main.c: 47: stopky = 1;
                                    225 ; genAssign
      0081ED A6 01            [ 1]  226 	ld	a, #0x01
      0081EF 6B 09            [ 1]  227 	ld	(0x09, sp), a
                                    228 ;	src/main.c: 48: start = milis();
                                    229 ; genCall
      0081F1 CD 82 B3         [ 4]  230 	call	_milis
      0081F4 1F 03            [ 2]  231 	ldw	(0x03, sp), x
      0081F6 17 01            [ 2]  232 	ldw	(0x01, sp), y
                                    233 ;	src/main.c: 50: LOW(SB_LED3);
                                    234 ; genSend
      0081F8 A6 20            [ 1]  235 	ld	a, #0x20
                                    236 ; genSend
      0081FA AE 50 05         [ 2]  237 	ldw	x, #0x5005
                                    238 ; genCall
      0081FD CD 85 B7         [ 4]  239 	call	_GPIO_WriteLow
                                    240 ;	src/main.c: 52: printf("START\r\n");
                                    241 ; skipping iCode since result will be rematerialized
                                    242 ; skipping iCode since result will be rematerialized
                                    243 ; genSend
      008200 AE 80 A3         [ 2]  244 	ldw	x, #(___str_3+0)
                                    245 ; genCall
      008203 CD 85 C3         [ 4]  246 	call	_puts
                                    247 ;	src/main.c: 54: while(PUSH(SB_S1));
                                    248 ; genLabel
      008206                        249 00101$:
                                    250 ; genSend
      008206 A6 40            [ 1]  251 	ld	a, #0x40
                                    252 ; genSend
      008208 AE 50 0F         [ 2]  253 	ldw	x, #0x500f
                                    254 ; genCall
      00820B CD 85 22         [ 4]  255 	call	_GPIO_ReadInputPin
                                    256 ; genIfx
      00820E 4D               [ 1]  257 	tnz	a
      00820F 26 03            [ 1]  258 	jrne	00170$
      008211 CC 82 06         [ 2]  259 	jp	00101$
      008214                        260 00170$:
                                    261 ; genLabel
      008214                        262 00105$:
                                    263 ;	src/main.c: 57: if(PUSH(SB_S2))
                                    264 ; genSend
      008214 A6 20            [ 1]  265 	ld	a, #0x20
                                    266 ; genSend
      008216 AE 50 0F         [ 2]  267 	ldw	x, #0x500f
                                    268 ; genCall
      008219 CD 85 22         [ 4]  269 	call	_GPIO_ReadInputPin
                                    270 ; genIfx
      00821C 4D               [ 1]  271 	tnz	a
      00821D 27 03            [ 1]  272 	jreq	00171$
      00821F CC 82 40         [ 2]  273 	jp	00110$
      008222                        274 00171$:
                                    275 ;	src/main.c: 59: stopky = 0;
                                    276 ; genAssign
      008222 0F 09            [ 1]  277 	clr	(0x09, sp)
                                    278 ;	src/main.c: 61: HIGH(SB_LED3);
                                    279 ; genSend
      008224 A6 20            [ 1]  280 	ld	a, #0x20
                                    281 ; genSend
      008226 AE 50 05         [ 2]  282 	ldw	x, #0x5005
                                    283 ; genCall
      008229 CD 87 28         [ 4]  284 	call	_GPIO_WriteHigh
                                    285 ;	src/main.c: 63: printf("STOP\r\n");
                                    286 ; skipping iCode since result will be rematerialized
                                    287 ; skipping iCode since result will be rematerialized
                                    288 ; genSend
      00822C AE 80 AA         [ 2]  289 	ldw	x, #(___str_5+0)
                                    290 ; genCall
      00822F CD 85 C3         [ 4]  291 	call	_puts
                                    292 ;	src/main.c: 65: while(PUSH(SB_S2));
                                    293 ; genLabel
      008232                        294 00106$:
                                    295 ; genSend
      008232 A6 20            [ 1]  296 	ld	a, #0x20
                                    297 ; genSend
      008234 AE 50 0F         [ 2]  298 	ldw	x, #0x500f
                                    299 ; genCall
      008237 CD 85 22         [ 4]  300 	call	_GPIO_ReadInputPin
                                    301 ; genIfx
      00823A 4D               [ 1]  302 	tnz	a
      00823B 26 03            [ 1]  303 	jrne	00172$
      00823D CC 82 32         [ 2]  304 	jp	00106$
      008240                        305 00172$:
                                    306 ; genLabel
      008240                        307 00110$:
                                    308 ;	src/main.c: 68: if(stopky == 1)
                                    309 ; genCmpEQorNE
      008240 7B 09            [ 1]  310 	ld	a, (0x09, sp)
      008242 4A               [ 1]  311 	dec	a
      008243 26 03            [ 1]  312 	jrne	00174$
      008245 CC 82 4B         [ 2]  313 	jp	00175$
      008248                        314 00174$:
      008248 CC 81 DF         [ 2]  315 	jp	00116$
      00824B                        316 00175$:
                                    317 ; skipping generated iCode
                                    318 ;	src/main.c: 70: cas = milis() - start;
                                    319 ; genCall
      00824B CD 82 B3         [ 4]  320 	call	_milis
      00824E 51               [ 1]  321 	exgw	x, y
                                    322 ; genMinus
      00824F 72 F2 03         [ 2]  323 	subw	y, (0x03, sp)
      008252 9F               [ 1]  324 	ld	a, xl
      008253 12 02            [ 1]  325 	sbc	a, (0x02, sp)
      008255 6B 0B            [ 1]  326 	ld	(0x0b, sp), a
      008257 9E               [ 1]  327 	ld	a, xh
      008258 12 01            [ 1]  328 	sbc	a, (0x01, sp)
      00825A 6B 0A            [ 1]  329 	ld	(0x0a, sp), a
                                    330 ;	src/main.c: 72: if(milis() - vypis > 1000)
                                    331 ; genCall
      00825C 90 89            [ 2]  332 	pushw	y
      00825E CD 82 B3         [ 4]  333 	call	_milis
      008261 17 10            [ 2]  334 	ldw	(0x10, sp), y
      008263 90 85            [ 2]  335 	popw	y
                                    336 ; genMinus
      008265 72 F0 07         [ 2]  337 	subw	x, (0x07, sp)
      008268 1F 14            [ 2]  338 	ldw	(0x14, sp), x
      00826A 7B 0F            [ 1]  339 	ld	a, (0x0f, sp)
      00826C 12 06            [ 1]  340 	sbc	a, (0x06, sp)
      00826E 6B 13            [ 1]  341 	ld	(0x13, sp), a
      008270 7B 0E            [ 1]  342 	ld	a, (0x0e, sp)
      008272 12 05            [ 1]  343 	sbc	a, (0x05, sp)
      008274 6B 12            [ 1]  344 	ld	(0x12, sp), a
                                    345 ; genCmp
                                    346 ; genCmpTnz
      008276 AE 03 E8         [ 2]  347 	ldw	x, #0x03e8
      008279 13 14            [ 2]  348 	cpw	x, (0x14, sp)
      00827B 4F               [ 1]  349 	clr	a
      00827C 12 13            [ 1]  350 	sbc	a, (0x13, sp)
      00827E 4F               [ 1]  351 	clr	a
      00827F 12 12            [ 1]  352 	sbc	a, (0x12, sp)
      008281 25 03            [ 1]  353 	jrc	00176$
      008283 CC 81 DF         [ 2]  354 	jp	00116$
      008286                        355 00176$:
                                    356 ; skipping generated iCode
                                    357 ;	src/main.c: 74: vypis = milis();
                                    358 ; genCall
      008286 90 89            [ 2]  359 	pushw	y
      008288 CD 82 B3         [ 4]  360 	call	_milis
      00828B 1F 09            [ 2]  361 	ldw	(0x09, sp), x
      00828D 17 07            [ 2]  362 	ldw	(0x07, sp), y
      00828F 90 85            [ 2]  363 	popw	y
                                    364 ;	src/main.c: 76: printf("Cas: %lu s\r\n", cas / 1000);
                                    365 ; genIPush
      008291 4B E8            [ 1]  366 	push	#0xe8
      008293 4B 03            [ 1]  367 	push	#0x03
      008295 5F               [ 1]  368 	clrw	x
      008296 89               [ 2]  369 	pushw	x
                                    370 ; genIPush
      008297 90 89            [ 2]  371 	pushw	y
      008299 1E 10            [ 2]  372 	ldw	x, (0x10, sp)
      00829B 89               [ 2]  373 	pushw	x
                                    374 ; genCall
      00829C CD 85 2F         [ 4]  375 	call	__divulong
      00829F 5B 08            [ 2]  376 	addw	sp, #8
                                    377 ; skipping iCode since result will be rematerialized
                                    378 ; skipping iCode since result will be rematerialized
                                    379 ; genIPush
      0082A1 89               [ 2]  380 	pushw	x
      0082A2 90 89            [ 2]  381 	pushw	y
                                    382 ; genIPush
      0082A4 4B B0            [ 1]  383 	push	#<(___str_6+0)
      0082A6 4B 80            [ 1]  384 	push	#((___str_6+0) >> 8)
                                    385 ; genCall
      0082A8 CD 86 15         [ 4]  386 	call	_printf
      0082AB 5B 06            [ 2]  387 	addw	sp, #6
                                    388 ; genGoto
      0082AD CC 81 DF         [ 2]  389 	jp	00116$
                                    390 ; genLabel
      0082B0                        391 00118$:
                                    392 ;	src/main.c: 80: }
                                    393 ; genEndFunction
      0082B0 5B 15            [ 2]  394 	addw	sp, #21
      0082B2 81               [ 4]  395 	ret
                                    396 	.area CODE
                                    397 	.area CONST
                                    398 	.area CONST
      008095                        399 ___str_1:
      008095 53 74 6F 70 6B 79 20   400 	.ascii "Stopky READY"
             52 45 41 44 59
      0080A1 0D                     401 	.db 0x0d
      0080A2 00                     402 	.db 0x00
                                    403 	.area CODE
                                    404 	.area CONST
      0080A3                        405 ___str_3:
      0080A3 53 54 41 52 54         406 	.ascii "START"
      0080A8 0D                     407 	.db 0x0d
      0080A9 00                     408 	.db 0x00
                                    409 	.area CODE
                                    410 	.area CONST
      0080AA                        411 ___str_5:
      0080AA 53 54 4F 50            412 	.ascii "STOP"
      0080AE 0D                     413 	.db 0x0d
      0080AF 00                     414 	.db 0x00
                                    415 	.area CODE
                                    416 	.area CONST
      0080B0                        417 ___str_6:
      0080B0 43 61 73 3A 20 25 6C   418 	.ascii "Cas: %lu s"
             75 20 73
      0080BA 0D                     419 	.db 0x0d
      0080BB 0A                     420 	.db 0x0a
      0080BC 00                     421 	.db 0x00
                                    422 	.area CODE
                                    423 	.area INITIALIZER
                                    424 	.area CABS (ABS)
