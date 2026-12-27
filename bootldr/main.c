#include "defs.h"
#include "main.h"


uint16_t origin = 0x6000;

void main(void) {
    outb(S0RS, 0b00000011);  // Master reset
    delus(1);
    outb(S0RS, 0b00010101);  // 8-N-1
    delus(1);

    outstr(tstmsg);
    outch('\r');

    while (1) {
        menushow();
        uint8_t key = inch();
        if ( key < '1' || key > '5') {
            outstr(unknown);
        }
        else{
            outch(key);
            outstr(menu_table[key - 0x31] + 3);

            switch (key - 0x31) {

                case 1: callBootldr(origin);
                    break;

            }
        }
    }
}
