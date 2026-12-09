class VGAOut {
    unsigned int vtimer;

    void begin(); //setar os gpio
    void frame(unsigned char* buffer);//desenhar o buffer pelo vga
};