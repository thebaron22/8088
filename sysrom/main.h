#include <stdint.h>

// Utils
extern void __attribute__((regparmcall)) delus(const uint16_t us);
extern void __attribute__((regparmcall)) outstr(const char* str);

// Serial
extern void __attribute__((regparmcall)) outch(uint8_t ch);
extern uint8_t inch();

// Menu
extern void menushow();

static inline void outb(uint16_t port, uint8_t val) {
    __asm__ volatile("outb %0, %1" : : "Nd"(port), "a"(val));
}

static inline uint8_t inb(uint16_t port) {
    uint8_t ret;
    __asm__ volatile("in al, %1" : "=a"(ret) : "Nd"(port));
    return ret;
}

const char tstmsg[] = "All your base are belong to us!\r\n";
