
	.cdecls C, LIST, "Compiler.h"
;------------------------------------------------
;		.data
;------------------------------------------------
GPIO_BASE			.equ	0x40000000
NVIC_BASE			.equ	0xe0000000
RCGCGPIO			.equ	0x608
GPIOHBCTL			.equ	0x06C
GPIODIR				.equ	0x400
GPIOAFSEL			.equ	0x420
GPIOPUR				.equ	0x510
GPIODEN				.equ	0x51C
GPIOAMSEL			.equ	0x528
GPIOPCTL			.equ	0x52C
GPIOLOCK			.equ	0x520
GPIOCR				.equ	0x524

RCGC2				.equ    0x108
DR8R				.equ    0x508

GPIODATA			.equ	0x000
EN3					.equ	0x10C
GPIOIM				.equ	0x410
GPIOICR				.equ	0x41C

SW_ON			    .equ	0x1E
SW_OFF				.equ	0x1D
SW_SLOW             .equ    0x1B
SW_FAST             .equ    0x17
SW_RESET            .equ    0x0F
;--------------------------------------------------
             .text                           ; Program Start
             .global RESET                   ; Define entry point
             .align	4
			 .sect ".text"

             .global Switch_Init
             .global Switch_Input
             .global LED_Init
             .global LED_On
             .global LED_Off
             .global Blink_slow
             .global Blink_fast
	         .global num_1
     	     .global num_3

;------------------------------------------------
;			switch initializition
;------------------------------------------------

LED_Init:
		mov r0, #GPIO_BASE ;RCGC2 -> enable
		mov r1, #0xFE000
		add r1, r1, r0
		mov r0, #RCGC2
		add r1, r1, r0

		ldr r0, [r1]
		orr r0, r0, #0x40 ;PG2 enable
		str r0, [r1]
		nop
		nop

		mov r0, #GPIO_BASE ;GPIODIR PG2 -> Output
		mov r1, #0x26000
		add r1, r1, r0
		mov r0, #GPIODIR
		add r1, r1, r0

		ldr r0, [r1]
		orr r0, r0, #0x04 ;Set PG2 -> 1
		str r0, [r1]

		mov r0, #GPIO_BASE ;GPIOAFSEL -> 0 to use as GPIO
		mov r1, #0x26000
		add r1, r1, r0
		mov r0, #GPIOAFSEL
		add r1, r1, r0

		ldr r0, [r1]
		bic r0, r0, #0x04 ;Set PG2 GPIOAFSEL -> 0
		str r0, [r1]

		mov r0, #GPIO_BASE ;GPIODR8R -> 8mA
		mov r1, #0x26000
		add r1, r1, r0
		mov r0, #DR8R
		add r1, r1, r0

		ldr r0, [r1]
		orr r0, r0, #0x04 ;Set PG2 GPIOAFSEL -> 0
		str r0, [r1]

		mov r0, #GPIO_BASE ;GPIODEN -> Enable
		mov r1, #0x26000
		add r1, r1, r0
		mov r0, #GPIODEN
		add r1, r1, r0

		ldr r0, [r1]
		orr r0, r0, #0x04 ;Set PG2 GPIODEN -> 1 is enable
		str r0, [r1]

Switch_Init:
		mov r0, #GPIO_BASE	;RCGC : General-Purpose Input/Output Run Mode Clock Gating Control
		mov r1, #0xFE000
		add r1, r1, r0
		mov r0, #RCGCGPIO
		add r1, r1, r0

		ldr r0, [r1]
		orr r0, r0, #0x800
		str r0, [r1]
		nop
		nop

		mov r0, #GPIO_BASE	;HBCTL : High-Performance Bus Control
		mov r1, #0xFE000
		add r1, r1, r0
		mov r0, #GPIOHBCTL
		add r1, r1, r0

		mov r0, #0x800
		str r0, [r1]
		nop
		nop

		mov r0, #GPIO_BASE	;DIR
		mov r1, #0x63000
		add r1, r1, r0
		mov r0, #GPIODIR
		add r1, r1, r0

		ldr r0, [r1]
		bic r0, r0, #0x1f
		str r0, [r1]

		mov r0, #GPIO_BASE	;AFSEL : Alternate Function Select
		mov r1, #0x63000
		add r1, r1, r0
		mov r0, #GPIOAFSEL
		add r1, r1, r0

		ldr r0, [r1]
		bic r0, r0, #0x1f
		str r0, [r1]

		mov r0, #GPIO_BASE	;PUR
		mov r1, #0x63000
		add r1, r1, r0
		mov r0, #GPIOPUR
		add r1, r1, r0

		ldr r0, [r1]
		orr r0, r0, #0x1f
		str r0, [r1]

		mov r0, #GPIO_BASE	;DEN
		mov r1, #0x63000
		add r1, r1, r0
		mov r0, #GPIODEN
		add r1, r1, r0

		ldr r0, [r1]
		orr r0, r0, #0x1f
		str r0, [r1]

		mov r0, #GPIO_BASE	;AMSEL : Analog Mode Select
		mov r1, #0x63000
		add r1, r1, r0
		mov r0, #GPIOAMSEL
		add r1, r1, r0

		mov r0, #0
		str r0, [r1]

		mov r0, #GPIO_BASE	;PCTL : Port Control
		mov r1, #0x63000
		add r1, r1, r0
		mov r0, #GPIOPCTL
		add r1, r1, r0

		ldr r0, [r1]
		orr r0, r0, #0x1f;#0x000f000f
		str r0, [r1]

		mov r0, #GPIO_BASE	;LOCK
		mov r1, #0x63000
		add r1, r1, r0
		mov r0, #GPIOLOCK
		add r1, r1, r0

		mov r0, #GPIO_BASE
		mov r2, #0xc400000
		add r2, r2, r0
		mov r0, #0xf4000
		add r2, r2, r0
		mov r0, #0x34b
		add r2, r2, r0

		ldr r0, [r1]
		orr r0, r0, r2
		str r0, [r1]

		mov r0, #GPIO_BASE	;CR
		mov r1, #0x63000
		add r1, r1, r0
		mov r0, #GPIOCR
		add r1, r1, r0

		ldr r0, [r1]
		mov r2, #0x00000000
		bic r0, r0, r2
		str r0, [r1]

Switch_Input:

		mov r5, #GPIO_BASE
		mov r1, #0x63000
		add r1, r1, r5
		mov r5, #0x7c
		add r1, r1, r5

		ldr r5, [r1]

DELAY:	MOVW r3,#0xffff

_DELAY_LOOP:
		CBZ r3,_DELAY_EXIT		;Compare and Branch on Zero
		sub r3,r3,#1
		B _DELAY_LOOP
_DELAY_EXIT:

		cmp r5, #SW_ON
		BEQ _on

		cmp r5, #SW_OFF
		BEQ _off

		cmp r5, #SW_SLOW
		BEQ _slow

		cmp r5, #SW_FAST
		BEQ _fast

		cmp r5, #SW_RESET
		BEQ _reset

		mov r1, #'A'
		b _EXIT

_on:
		mov r1, #'B'
		b _EXIT

_off:
		mov r1, #'C'
		b _EXIT

_slow:
		mov r1, #'D'
		b _EXIT

_fast:
		mov r1, #'E'
		b _EXIT

_reset:
		mov r1, #'F'
		b _EXIT

_EXIT:
		bx lr

num_1:
		mov r0, r1
		bx lr

num_3:
		mov r0, #'D'
		bx lr

LED_On:
		mov r0, #GPIO_BASE
		mov r1, #0x26000
		add r1, r1, r0
		mov r0, #0x10
		add r1, r1, r0

		mov r0, #0x04
		str r0,[r1]
		bx lr

LED_Off:
		mov r0, #GPIO_BASE
		mov r1, #0x26000
		add r1, r1, r0
		mov r0, #0x10
		add r1, r1, r0

		mov r0, #0x00
		str r0,[r1]
		bx lr

Blink_slow:
		cmp r2, #0x0
		IT EQ
		MOVEQ r2, #0x05
		mov r3, lr
		bl LED_On
		mov lr, r3

Delay_slow_on:
		mov r4, #0xffff
		mov r4, r4, LSL #0x05

Delay_slow_on_Loop:
		sub r4, r4, #0x01
		cmp r4, #0x00
		BEQ Turn_off_after_on_slow
		b Delay_slow_on_Loop

Turn_off_after_on_slow:
		mov r5, lr
		bl LED_Off
		mov lr, r5

Delay_slow_off:
		mov r4, #0xffff
		mov r4, r4, LSL #0x05

Delay_slow_off_Loop:
		sub r4, r4, #0x01
		cmp r4, #0x00
		BEQ Check_5times_slow
		b Delay_slow_off_Loop

Check_5times_slow:
		sub r2, r2, #0x01
		cmp r2, #0x00
		BEQ _EXIT
		b Blink_slow

Blink_fast:
		cmp r2, #0x0
		IT EQ
		MOVEQ r2, #0x05
		mov r3, lr
		bl LED_On
		mov lr, r3

Delay_fast_on:
		mov r4, #0xffff
		mov r4, r4, LSL #0x03

Delay_fast_on_Loop:
		sub r4, r4, #0x01
		cmp r4, #0x00
		BEQ Turn_off_after_on_fast
		b Delay_fast_on_Loop

Turn_off_after_on_fast:
		mov r5, lr
		bl LED_Off
		mov lr, r5

Delay_slow_fast:
		mov r4, #0xffff
		mov r4, r4, LSL #0x03

Delay_fast_off_Loop:
		sub r4, r4, #0x01
		cmp r4, #0x00
		BEQ Check_5times_fast
		b Delay_fast_off_Loop

Check_5times_fast:
		sub r2, r2, #0x01
		cmp r2, #0x00
		BEQ _EXIT
		b Blink_fast

			.retain
			.retainrefs
