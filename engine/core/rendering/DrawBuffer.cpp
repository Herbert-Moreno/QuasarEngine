#include "DrawBuffer.h"

DrawBuffer::DrawBuffer(unsigned int width, unsigned int height) {
  this->buffer = new unsigned char[width*height];
  this->width = width;
  this->height = height;
}

DrawBuffer::~DrawBuffer() {
  delete this->buffer;
}

void DrawBuffer::putPixel(int x, int y, unsigned char color) {
  //unsigned where = x*pixelwidth + y*pitch;
}