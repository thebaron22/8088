#include <stdint.h>

#define S0 0b10000000  // First 6850 Serial port

extern void delus(uint8_t us);
extern void outstr(char *str);

static inline void outb(uint16_t port, uint8_t val) {
    __asm__ volatile("out %1, %0" : : "a"(val), "Nd"(port));
}

static inline uint8_t inb(uint16_t port) {
    uint8_t ret;
    __asm__ volatile("in %0, %1" : "=a"(ret) : "Nd"(port));
    return ret;
}

volatile uint16_t foo1 = 64;
volatile uint16_t foo2 = 65;
volatile uint8_t  foo3;

const char tstmsg[] = "All your base are belong to us!\n";

void main(void) {
    outb(S0, 0b00000011);  // Master reset

    delus(1);

    outb(S0, 0b00010101);  // 8-N-1

    /* Main firmware loop */
    while (1) {
        __asm__ volatile("hlt");
    }
}
