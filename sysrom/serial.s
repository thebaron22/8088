.intel_syntax noprefix
.code16

.include "defs.inc"

.section .text
.global outch
.global inch

/*
                Function calling convention.
                Stack layout after pushing BP:
                [bp]   = old BP
                [bp+2] = 16-bit Return Address
                [bp+4] = First parameter
                [bp+6] = Second parameter

                */
outch:
	push ax
outchtxrdy:
	in   al, OFFSET     S0RS
	test al, 0b00000010
	jz   outchtxrdy

	pop  ax
	out OFFSET S0DA, al

outchend:
	pop bp
	ret

inch:
inchrxrdy:
	in   al, S0RS
	test al, 0b00000001
	jz   inchrxrdy

	in al, S0DA
	ret
