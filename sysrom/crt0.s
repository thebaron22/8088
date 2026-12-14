.code16
.intel_syntax noprefix

.section .text.boot, "ax"
.global  _start

_start:
	cli
	cld

	xor ax, ax // Set ES to beginning of memory
	mov es, ax
	mov bx, 8  // 8 segments * 64 KB = 512 KB

.clear_segment:
	xor di, di
	mov cx, 0x8000 // 32k words
	rep stosw

	mov dx, es     // next segment
	add dx, 0x1000
	mov es, dx

	dec bx
	jnz .clear_segment // Last segment?

	// Setup  DS and ES
	xor ax, ax
	mov es, ax
	mov ds, ax

	// Set up Stack Segment (SS:SP) in RAM (0000:7C00)
	mov ss, ax
	mov sp, 0x7C00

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

