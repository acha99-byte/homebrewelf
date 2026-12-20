#include <stdint.h>

extern uint8_t __bss_start[];
extern uint8_t __bss_end[];

int Menu_Main(void);

int __entry_menu(int argc, char **argv)
{
    (void)argc;
    (void)argv;

    for (uint8_t *p = __bss_start; p < __bss_end; ++p) {
        *p = 0;
    }

    return Menu_Main();
}
