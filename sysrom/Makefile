# Files
C   = main.c
S   = crt0.s serial.s strings.s menu.s
OBJ = $(C:.c=.o) $(S:.s=.o)
LST = $(S:.s=.lst) sysrom.lst
SYS = sysrom.bin sysrom.elf sysrom.hex sysrom.map

# Flags
ASFLAGS  = -ahlms
CFLAGS   = -march=i8088 -masm=intel -Os -ffreestanding -fno-builtin -Wall -Wextra -Werror
LDFLAGS  = -T sysrom.ld -Map=sysrom.map --nostdlib

.PHONY: all clean

all: sysrom.lst sysrom.bin sysrom.hex

sysrom.bin: sysrom.elf
	ia16-elf-objcopy -O binary --gap-fill=0xFF --pad-to=0x100000 sysrom.elf sysrom.bin
	ia16-elf-size -A sysrom.elf

sysrom.hex: sysrom.bin
	ia16-elf-objcopy -I binary -O ihex --change-addresses=0x70000 sysrom.bin sysrom.hex

sysrom.lst: sysrom.elf
	ia16-elf-objdump -d -S -s -t -M intel,i8086 sysrom.elf > sysrom.lst

sysrom.elf: $(OBJ)
	ia16-elf-ld $(LDFLAGS) -o sysrom.elf $(OBJ)

%.o: %.c defs.h Makefile
	ia16-elf-gcc $(CFLAGS) -c $< -o $@

%.o: %.s defs.inc
	ia16-elf-as $(ASFLAGS) -al=$*.lst $< -o $@

defs.inc: defs.h
	perl -ne 'print ".equ $$1, $$2\n" if /^#define\s+(\w+)\s+(0x[0-9A-Fa-f]+|0b[01]+|\d+)/' defs.h > defs.inc

clean:
	rm -f $(OBJ) $(LST) $(SYS) defs.inc
