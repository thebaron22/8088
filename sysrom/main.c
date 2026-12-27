#include "defs.h"
#include "main.h"

void main(void) {
    outb(S0RS, 0b00000011);  // Master reset
    delus(1);
    outb(S0RS, 0b00010101);  // 8-N-1
    delus(1);

    outstr(tstmsg);
    outch('\r');

    menushow();
    while (1) {
        outch(inch());
    }
}
