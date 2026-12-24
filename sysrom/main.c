#include <stdint.h>
#include "def.h"

extern void delus(const uint16_t us);
extern void outstr(const char* str);

static inline void outb(uint16_t port, uint8_t val) {
    __asm__ volatile("outb %0, %1" : : "Nd"(port), "a"(val));
}

static inline uint8_t inb(uint16_t port) {
    uint8_t ret;
    __asm__ volatile("in al, %1" : "=a"(ret) : "Nd"(port));
    return ret;
}

const char tstmsg[] = "All your base are belong to us!\n";

void main(void) {
    outb(S0RS, 0b00000011);  // Master reset
    delus(1);
    outb(S0RS, 0b00010101);  // 8-N-1
    delus(1);

    while (1) {
        outstr(tstmsg);
        for (uint16_t i = 0; i < 50; i++) {
            delus(65535);
        }
    }
}
