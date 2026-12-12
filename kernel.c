#include <inttypes.h>

void main(void){
   volatile unsigned short *vga = (unsigned short *)0xB8000;
   vga[0] = 0x0F48;
   vga[1] = 0x0F45;
   vga[2] = 0xF04C;
   vga[3] = 0xF04C;
   vga[4] = 0xF04F;
}

