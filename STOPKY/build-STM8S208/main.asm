;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler 
; Version 4.4.0 #14620 (Linux)
;--------------------------------------------------------
	.module main
	.optsdcc -mstm8
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _main
	.globl _puts
	.globl _printf
	.globl _init_uart1
	.globl _milis
	.globl _init_milis
	.globl _GPIO_ReadInputPin
	.globl _GPIO_WriteLow
	.globl _GPIO_WriteHigh
	.globl _GPIO_Init
	.globl _CLK_HSIPrescalerConfig
	.globl _init
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area DATA
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area INITIALIZED
;--------------------------------------------------------
; Stack segment in internal ram
;--------------------------------------------------------
	.area SSEG
__start__stack:
	.ds	1

;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area DABS (ABS)

; default segment ordering for linker
	.area HOME
	.area GSINIT
	.area GSFINAL
	.area CONST
	.area INITIALIZER
	.area CODE

;--------------------------------------------------------
; interrupt vector
;--------------------------------------------------------
	.area HOME
__interrupt_vect:
	int s_GSINIT ; reset
	int _TRAP_IRQHandler ; trap
	int _TLI_IRQHandler ; int0
	int _AWU_IRQHandler ; int1
	int _CLK_IRQHandler ; int2
	int _EXTI_PORTA_IRQHandler ; int3
	int _EXTI_PORTB_IRQHandler ; int4
	int _EXTI_PORTC_IRQHandler ; int5
	int _EXTI_PORTD_IRQHandler ; int6
	int _EXTI_PORTE_IRQHandler ; int7
	int _CAN_RX_IRQHandler ; int8
	int _CAN_TX_IRQHandler ; int9
	int _SPI_IRQHandler ; int10
	int _TIM1_UPD_OVF_TRG_BRK_IRQHandler ; int11
	int _TIM1_CAP_COM_IRQHandler ; int12
	int _TIM2_UPD_OVF_BRK_IRQHandler ; int13
	int _TIM2_CAP_COM_IRQHandler ; int14
	int _TIM3_UPD_OVF_BRK_IRQHandler ; int15
	int _TIM3_CAP_COM_IRQHandler ; int16
	int _UART1_TX_IRQHandler ; int17
	int _UART1_RX_IRQHandler ; int18
	int _I2C_IRQHandler ; int19
	int _UART3_TX_IRQHandler ; int20
	int _UART3_RX_IRQHandler ; int21
	int _ADC2_IRQHandler ; int22
	int _TIM4_UPD_OVF_IRQHandler ; int23
	int _EEPROM_EEC_IRQHandler ; int24
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area HOME
	.area GSINIT
	.area GSFINAL
	.area GSINIT
	call	___sdcc_external_startup
	tnz	a
	jreq	__sdcc_init_data
	jp	__sdcc_program_startup
__sdcc_init_data:
; stm8_genXINIT() start
	ldw x, #l_DATA
	jreq	00002$
00001$:
	clr (s_DATA - 1, x)
	decw x
	jrne	00001$
00002$:
	ldw	x, #l_INITIALIZER
	jreq	00004$
00003$:
	ld	a, (s_INITIALIZER - 1, x)
	ld	(s_INITIALIZED - 1, x), a
	decw	x
	jrne	00003$
00004$:
; stm8_genXINIT() end
	.area GSFINAL
	jp	__sdcc_program_startup
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area HOME
	.area HOME
__sdcc_program_startup:
	jp	_main
;	return from main will return to caller
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area CODE
;	src/main.c: 20: void init(void)
; genLabel
;	-----------------------------------------
;	 function init
;	-----------------------------------------
;	Register assignment is optimal.
;	Stack space usage: 0 bytes.
_init:
;	src/main.c: 22: CLK_HSIPrescalerConfig(CLK_PRESCALER_HSIDIV1); // taktovani MCU na 16MHz
; genSend
	clr	a
; genCall
	call	_CLK_HSIPrescalerConfig
;	src/main.c: 23: init_milis();
; genCall
	call	_init_milis
;	src/main.c: 24: init_uart1();
; genCall
	call	_init_uart1
;	src/main.c: 26: GPIO_Init(SB_LED3_PORT, SB_LED3_PIN, GPIO_MODE_OUT_PP_LOW_SLOW);
; genIPush
	push	#0xc0
; genSend
	ld	a, #0x20
; genSend
	ldw	x, #0x5005
; genCall
	call	_GPIO_Init
;	src/main.c: 27: GPIO_Init(SB_S1_PORT, SB_S1_PIN, GPIO_MODE_IN_PU_NO_IT);
; genIPush
	push	#0x40
; genSend
	ld	a, #0x40
; genSend
	ldw	x, #0x500f
; genCall
	call	_GPIO_Init
;	src/main.c: 28: GPIO_Init(SB_S2_PORT, SB_S2_PIN, GPIO_MODE_IN_PU_NO_IT);
; genIPush
	push	#0x40
; genSend
	ld	a, #0x20
; genSend
	ldw	x, #0x500f
; genCall
	call	_GPIO_Init
; genLabel
00101$:
;	src/main.c: 29: }
; genEndFunction
	ret
;	src/main.c: 32: int main(void)
; genLabel
;	-----------------------------------------
;	 function main
;	-----------------------------------------
;	Register assignment might be sub-optimal.
;	Stack space usage: 21 bytes.
_main:
	sub	sp, #21
;	src/main.c: 34: uint32_t start = 0;
; genAssign
	clrw	x
	ldw	(0x03, sp), x
	ldw	(0x01, sp), x
;	src/main.c: 36: uint32_t vypis = 0;
; genAssign
	clrw	x
	ldw	(0x07, sp), x
	ldw	(0x05, sp), x
;	src/main.c: 38: int stopky = 0;
; genAssign
	clr	(0x09, sp)
;	src/main.c: 40: init();
; genCall
	call	_init
;	src/main.c: 41: printf("Stopky READY\r\n");
; skipping iCode since result will be rematerialized
; skipping iCode since result will be rematerialized
; genSend
	ldw	x, #(___str_1+0)
; genCall
	call	_puts
;	src/main.c: 43: while(1)
; genLabel
00116$:
;	src/main.c: 45: if(PUSH(SB_S1))
; genSend
	ld	a, #0x40
; genSend
	ldw	x, #0x500f
; genCall
	call	_GPIO_ReadInputPin
; genIfx
	tnz	a
	jreq	00169$
	jp	00105$
00169$:
;	src/main.c: 47: stopky = 1;
; genAssign
	ld	a, #0x01
	ld	(0x09, sp), a
;	src/main.c: 48: start = milis();
; genCall
	call	_milis
	ldw	(0x03, sp), x
	ldw	(0x01, sp), y
;	src/main.c: 50: LOW(SB_LED3);
; genSend
	ld	a, #0x20
; genSend
	ldw	x, #0x5005
; genCall
	call	_GPIO_WriteLow
;	src/main.c: 52: printf("START\r\n");
; skipping iCode since result will be rematerialized
; skipping iCode since result will be rematerialized
; genSend
	ldw	x, #(___str_3+0)
; genCall
	call	_puts
;	src/main.c: 54: while(PUSH(SB_S1));
; genLabel
00101$:
; genSend
	ld	a, #0x40
; genSend
	ldw	x, #0x500f
; genCall
	call	_GPIO_ReadInputPin
; genIfx
	tnz	a
	jrne	00170$
	jp	00101$
00170$:
; genLabel
00105$:
;	src/main.c: 57: if(PUSH(SB_S2))
; genSend
	ld	a, #0x20
; genSend
	ldw	x, #0x500f
; genCall
	call	_GPIO_ReadInputPin
; genIfx
	tnz	a
	jreq	00171$
	jp	00110$
00171$:
;	src/main.c: 59: stopky = 0;
; genAssign
	clr	(0x09, sp)
;	src/main.c: 61: HIGH(SB_LED3);
; genSend
	ld	a, #0x20
; genSend
	ldw	x, #0x5005
; genCall
	call	_GPIO_WriteHigh
;	src/main.c: 63: printf("STOP\r\n");
; skipping iCode since result will be rematerialized
; skipping iCode since result will be rematerialized
; genSend
	ldw	x, #(___str_5+0)
; genCall
	call	_puts
;	src/main.c: 65: while(PUSH(SB_S2));
; genLabel
00106$:
; genSend
	ld	a, #0x20
; genSend
	ldw	x, #0x500f
; genCall
	call	_GPIO_ReadInputPin
; genIfx
	tnz	a
	jrne	00172$
	jp	00106$
00172$:
; genLabel
00110$:
;	src/main.c: 68: if(stopky == 1)
; genCmpEQorNE
	ld	a, (0x09, sp)
	dec	a
	jrne	00174$
	jp	00175$
00174$:
	jp	00116$
00175$:
; skipping generated iCode
;	src/main.c: 70: cas = milis() - start;
; genCall
	call	_milis
	exgw	x, y
; genMinus
	subw	y, (0x03, sp)
	ld	a, xl
	sbc	a, (0x02, sp)
	ld	(0x0b, sp), a
	ld	a, xh
	sbc	a, (0x01, sp)
	ld	(0x0a, sp), a
;	src/main.c: 72: if(milis() - vypis > 1000)
; genCall
	pushw	y
	call	_milis
	ldw	(0x10, sp), y
	popw	y
; genMinus
	subw	x, (0x07, sp)
	ldw	(0x14, sp), x
	ld	a, (0x0f, sp)
	sbc	a, (0x06, sp)
	ld	(0x13, sp), a
	ld	a, (0x0e, sp)
	sbc	a, (0x05, sp)
	ld	(0x12, sp), a
; genCmp
; genCmpTnz
	ldw	x, #0x03e8
	cpw	x, (0x14, sp)
	clr	a
	sbc	a, (0x13, sp)
	clr	a
	sbc	a, (0x12, sp)
	jrc	00176$
	jp	00116$
00176$:
; skipping generated iCode
;	src/main.c: 74: vypis = milis();
; genCall
	pushw	y
	call	_milis
	ldw	(0x09, sp), x
	ldw	(0x07, sp), y
	popw	y
;	src/main.c: 76: printf("Cas: %lu s\r\n", cas / 1000);
; genIPush
	push	#0xe8
	push	#0x03
	clrw	x
	pushw	x
; genIPush
	pushw	y
	ldw	x, (0x10, sp)
	pushw	x
; genCall
	call	__divulong
	addw	sp, #8
; skipping iCode since result will be rematerialized
; skipping iCode since result will be rematerialized
; genIPush
	pushw	x
	pushw	y
; genIPush
	push	#<(___str_6+0)
	push	#((___str_6+0) >> 8)
; genCall
	call	_printf
	addw	sp, #6
; genGoto
	jp	00116$
; genLabel
00118$:
;	src/main.c: 80: }
; genEndFunction
	addw	sp, #21
	ret
	.area CODE
	.area CONST
	.area CONST
___str_1:
	.ascii "Stopky READY"
	.db 0x0d
	.db 0x00
	.area CODE
	.area CONST
___str_3:
	.ascii "START"
	.db 0x0d
	.db 0x00
	.area CODE
	.area CONST
___str_5:
	.ascii "STOP"
	.db 0x0d
	.db 0x00
	.area CODE
	.area CONST
___str_6:
	.ascii "Cas: %lu s"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CODE
	.area INITIALIZER
	.area CABS (ABS)
