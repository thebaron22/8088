.intel_syntax noprefix
.code16

.section .text.boot, "ax"
.global  _start

_start:
	cli
	cld

	// Fill boot loaded ROMs segment with 0xFF like in flash
	mov ax, 0x6000
	mov es, ax
	mov ax, 0xFFFF

	xor di, di
	mov cx, 0x8000 // 32k words
	rep stosw

	// Clear DS
	mov ax, 0x7000
	mov es, ax
	xor ax, ax

	xor di, di
	mov cx, 0x8000 // 32k words
	rep stosw

	// Setup  DS and ES
	mov ax, 0x7000
	mov es, ax
	mov ds, ax

	// Set up Stack Segment (SS:SP) in RAM (7000:FFFF)
	mov ss, ax
	mov sp, 0xFFFF

.loaddata:
	// Load .data into ram
	mov si, offset _etext
	mov di, offset _sdata
	mov cx, offset _edata
	sub cx, di
	jz  .loadbss
	rep movsb es:[di], cs:[si]

.loadbss:
	// Load .bss into ram
	mov si, offset _edata
	mov di, offset _sbss
	mov cx, offset _ebss
	sub cx, di
	jz  .call_main
	rep movsb es:[di], cs:[si]

.call_main:
	call main

.halt:
	hlt
	jmp .halt

// 8088 Reset Vector placed at physical address 0xFFFF0
.section .reset, "ax"
.byte    0xEA         // Far JMP opcode (JMP FAR ptr16:16)
.word    _start       // Target offset
.word    0xF000       // Target segment (for a 64 KB ROM at F0000-FFFFF)

