#include <stdint.h>

// Utils
extern void __attribute__((regparmcall)) delus(const uint16_t us);
extern void __attribute__((regparmcall)) outstr(const char* str);

// Serial
extern void __attribute__((regparmcall)) outch(uint8_t ch);
extern uint8_t inch();

// Menu
extern void menushow();
extern void callBootldr(uint16_t origin);

static inline void outb(uint16_t port, uint8_t val) {
    __asm__ volatile("outb %0, %1" : : "Nd"(port), "a"(val));
}

static inline uint8_t inb(uint16_t port) {
    uint8_t ret;
    __asm__ volatile("in al, %1" : "=a"(ret) : "Nd"(port));
    return ret;
}

const char tstmsg[] = "All your base are belong to us!\r\n";
const char unknown[] = "Unknown command\r\n";

const char * const menu_table[] = {
    "\r\n=== Bootloader ===\r\n",
    "1. Upload ROM\r\n",
    "2. Download ROM\r\n",
    "3. Execute ROM\r\n",
    "4. Origin for ROM\r\n",
    "5. Size of ROM\r\n",
    "Select> "
};
const uint8_t menu_count = sizeof(menu_table) / sizeof(menu_table[0]);
