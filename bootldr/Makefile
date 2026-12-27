# Files
C   = main.c
S   = crt0.s serial.s strings.s menu.s boot.s
OBJ = $(C:.c=.o) $(S:.s=.o)
LST = $(S:.s=.lst) bootldr.lst
SYS = bootldr.bin bootldr.elf bootldr.hex bootldr.map

# Flags
ASFLAGS  = -ahlms
CFLAGS   = -march=i8088 -masm=intel -Os -ffreestanding -fno-builtin -Wall -Wextra -Werror -fno-merge-constants
LDFLAGS  = -T bootldr.ld -Map=bootldr.map --nostdlib

.PHONY: all clean

all: bootldr.lst bootldr.bin bootldr.hex

bootldr.bin: bootldr.elf
	ia16-elf-objcopy -O binary --gap-fill=0xFF --pad-to=0x100000 bootldr.elf bootldr.bin
	ia16-elf-size -A bootldr.elf

bootldr.hex: bootldr.bin
	ia16-elf-objcopy -I binary -O ihex --change-addresses=0x70000 bootldr.bin bootldr.hex

bootldr.lst: bootldr.elf
	ia16-elf-objdump -d -S -s -t -j .text -j .rodata -j .reset -M intel,i8086 bootldr.elf > bootldr.lst

bootldr.elf: $(OBJ)
	ia16-elf-ld $(LDFLAGS) -o bootldr.elf $(OBJ)

%.o: %.c defs.h Makefile
	ia16-elf-gcc $(CFLAGS) -c $< -o $@

%.o: %.s defs.inc
	ia16-elf-as $(ASFLAGS) -al=$*.lst $< -o $@

defs.inc: defs.h
	perl -ne 'print ".equ $$1, $$2\n" if /^#define\s+(\w+)\s+(0x[0-9A-Fa-f]+|0b[01]+|\d+)/' defs.h > defs.inc

clean:
	rm -f $(OBJ) $(LST) $(SYS) defs.inc
