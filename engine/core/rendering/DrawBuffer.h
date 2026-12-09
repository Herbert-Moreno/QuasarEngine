class DrawBuffer {
  public:
    unsigned char* buffer;
    unsigned int width, height;

    DrawBuffer(unsigned int width, unsigned int height);
    ~DrawBuffer();

    void putPixel(int x, int y, unsigned char color);
    void swapBuffer();
};
