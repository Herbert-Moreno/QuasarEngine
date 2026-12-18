#include "VGAOutput.h"

unsigned int hsync;
unsigned int vsync;
unsigned int frontporch;
unsigned int backporch;
void VGA::begin() {}
void VGA::frame(DrawBuffer* buffer) {
    for (int i = 0; i < buffer->width*buffer->height; i++) {
        pixel(buffer->buffer[i]);
        if (i%buffer->width == 0) {
            VGA::hSync();
        }
    }
}
void VGA::hSync() {}
void VGA::vSync() {}
void VGA::pixel(unsigned short p) {}
#include "DrawBuffer.h"

namespace VGA {

void begin(); //setar os gpio
void frame(DrawBuffer* buffer);//desenhar o buffer pelo vga
void hSync();
void vSync();
void pixel(unsigned short p);
}