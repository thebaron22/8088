.intel_syntax noprefix
.code16

.section .rodata

str_hdr:  .asciz "\r\n=== Bootloader ===\r\n"
str_opt1: .asciz "1. Upload ROM\r\n"
str_opt2: .asciz "2. Download ROM\r\n"
str_opt3: .asciz "3. Execute ROM\r\n"
str_opt4: .asciz "3. Origin for ROM\r\n"
str_opt5: .asciz "3. Size of ROM\r\n"
str_prmt: .asciz "Select> "

menu_table:
	.word str_hdr
	.word str_opt1
	.word str_opt2
	.word str_opt3
	.word str_opt4
	.word str_opt5
	.word str_prmt

.equ MENU_COUNT, ( . - menu_table) / 2

.section .text
.global  menushow

menushow:
	push si
	push cx
	xor  si, si
	mov  cx, MENU_COUNT

menu_loop:
	mov  ax, word ptr cs : [menu_table + si]
	push si
	call outstr
	pop  si
	add  si, 2
	loop menu_loop

	pop cx
	pop si
	ret
