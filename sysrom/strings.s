.intel_syntax noprefix
.code16

.include "defs.inc"

.section .text
.global  delus
.global  outstr

/*
Function calling convention.
Stack layout after pushing BP:
[bp]   = old BP
[bp+2] = 16-bit Return Address
[bp+4] = First parameter
[bp+6] = Second parameter
*/

outstr:
	push bp
	mov  bp, sp
	mov  si, [bp+4]

tmloop:
	test byte ptr cs:[si], 0xff		// Test for \0 terminated string
	jz   tmend

txrdy:
	in  al, OFFSET S0RS
	and al, 0b00000010
	jz  txrdy

	lodsb cs:[si]
	out   OFFSET S0DA, al
	jmp   tmloop

tmend:
	pop bp
	ret

/*

Target Delay  | Value to Pass (N) | Actual Cycles | Actual Duration
--------------+-------------------+---------------+----------------
~15 us        | 1                 | 70            | 14.67 us
~50 us        | 10                | 250           | 52.38 us
~100 us       | 21                | 470           | 98.48 us
~250 us       | 57                | 1,190         | 249.3 us
~500 us       | 117               | 2,390         | 500.8 us
~1 ms         | 236               | 4,770         | 999.4 us
~10 ms        | 2,384             | 47,730        | 10.00 ms
~50 ms        | 11,929            | 238,630       | 50.00 ms
~100 ms       | 23,861            | 477,270       | 100.0 ms
~150 ms       | 35,793            | 715,910       | 150.0 ms
~200 ms       | 47,725            | 954,550       | 200.0 ms
~250 ms       | 59,657            | 1,193,190     | 250.0 ms
Max (65,535)  | 65,535            | 1,310,750     | 274.6 ms

*/

delus:
	mov  cx, ax

dloop:
	nop
	loop dloop

	pop bp
	ret

