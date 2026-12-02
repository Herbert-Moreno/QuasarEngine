class DrawBuffer {
  public:
    unsigned char* buffer;
    unsigned int width, height;

    DrawBuffer(/* args */);
    ~DrawBuffer();

    void putPixel(int x, int y, unsigned char color);
};
