# Files
C   = main.c
S   = crt0.s utils.s
OBJ = $(C:.c=.o) $(S:.s=.o)
LST = $(S:.s=.lst) sysrom.lst
SYS = sysrom.bin sysrom.elf

# Flags
ASFLAGS  = -ahlms
CFLAGS   = -march=i8088 -masm=intel -Os -ffreestanding -fno-builtin -Wall -Wextra -Werror
LDFLAGS  = -T sysrom.ld -Map=sysrom.map --nostdlib

.PHONY: all clean

all: sysrom.lst sysrom.bin

sysrom.bin: sysrom.elf
	ia16-elf-objcopy -O binary --gap-fill=0xFF --pad-to=0x100000 sysrom.elf sysrom.bin
	ia16-elf-size -A sysrom.elf

sysrom.lst: sysrom.elf
	ia16-elf-objdump -d -S -s -t -M intel,i8086 sysrom.elf > sysrom.lst

sysrom.elf: $(OBJ)
	ia16-elf-ld $(LDFLAGS) -o sysrom.elf $(OBJ)

%.o: %.c
	ia16-elf-gcc $(CFLAGS) -c $< -o $@

%.o: %.s
	ia16-elf-as $(ASFLAGS) -al=$*.lst $< -o $@

clean:
	rm -f $(OBJ) $(LST) $(SYS)
