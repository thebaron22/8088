.intel_syntax noprefix
.code16

/*
.section .rodata

str_hdr:  .asciz "\r\n=== Bootloader ===\r\n"
.type str_hdr, @object
.size str_hdr, . - str_hdr
str_opt1: .asciz "1. Upload ROM\r\n"
.type str_opt1, @object
.size str_opt1, . - str_opt1
str_opt2: .asciz "2. Download ROM\r\n"
.type str_opt2, @object
.size str_opt2, . - str_opt2
str_opt3: .asciz "3. Execute ROM\r\n"
.type str_opt3, @object
.size str_opt3, . - str_opt3
str_opt4: .asciz "4. Origin for ROM\r\n"
.type str_opt4, @object
.size str_opt4, . - str_opt4
str_opt5: .asciz "5. Size of ROM\r\n"
.type str_opt5, @object
.size str_opt5, . - str_opt5
str_prmt: .asciz "Select> "
.type str_prmt, @object
.size str_prmt, . - str_prmt

menu_table:
	.word str_hdr
	.word str_opt1
	.word str_opt2
	.word str_opt3
	.word str_opt4
	.word str_opt5
	.word str_prmt

.equ MENU_COUNT, ( . - menu_table) / 2
.type str_hdr, @object
.size str_hdr, . - str_hdr
*/

.section .text
.global  menushow

menushow:
	push si
	push cx
	xor  si, si
	mov  cx, menu_count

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
