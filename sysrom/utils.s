.intel_syntax noprefix

.include "def.inc"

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
	test byte ptr cs:[si], 0xff		# Test for \0 terminated string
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
	Delay loop(Timings below)
*/

delus:
	push bp
	mov  bp, sp
	mov  cx, [bp+4]

dloop:
	nop
	loop dloop

	pop bp
	ret

/*
delus timing

Overhead: 					18.65 us
Each additional iteration:	 4.61 us

Iterations (N)	Total Cycles	Total Execution Time
1				89				18.65 us
2				111				23.26 us
10				287				60.13 us
100				2,267			475.00 us
1,000			22,067			4.63 ms
10,000			220,067			46.12 ms
21,689			477,225			100.00 ms
43,381			954,449			200.00 ms
65,073			1,431,673		300.00 ms
86,765			1,908,897		400.00 ms
108,457			2,386,121		500.00 ms
216,916			4,772,219		1,000.00 ms

*/
