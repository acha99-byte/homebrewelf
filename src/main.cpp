extern "C" {
#include <legacywiiu/source/os_functions.h>
#include <legacywiiu/source/vpad_functions.h>
}

extern "C" char __app_version;   // the symbol's address is its value
extern "C" char __screen_base;

extern "C" int Menu_Main(void)
{
    InitOSFunctionPointers();
    InitVPadFunctionPointers();

    unsigned long ver  = reinterpret_cast<unsigned long>(&__app_version);
    unsigned long base = reinterpret_cast<unsigned long>(&__screen_base);

    OSScreenInit();
    unsigned int sz0 = OSScreenGetBufferSizeEx(0);
    OSScreenSetBufferEx(0, reinterpret_cast<void *>(base));
    OSScreenSetBufferEx(1, reinterpret_cast<void *>(base + sz0));
    OSScreenEnableEx(0, 1);
    OSScreenEnableEx(1, 1);

    char ver_msg[] = "myapp v0.0";
    ver_msg[7] = '0' + ((ver >> 8) & 0xF);
    ver_msg[9] = '0' + (ver & 0xF);

    const char greeting[] = "hello chat";

    VPADData vpad;
    int err;
    while (true) {
        VPADRead(0, &vpad, 1, &err);
        if (vpad.btns_d & VPAD_BUTTON_HOME) break;

        for (int i = 0; i < 2; i++) {
            OSScreenClearBufferEx(i, 0);
            OSScreenPutFontEx(i, 0, 0, ver_msg);
            OSScreenPutFontEx(i, 0, 2, greeting);
            OSScreenFlipBuffersEx(i);
        }
    }
    return 0;
}
