#include <stdio.h>

#include "pico/stdlib.h"

int main(void)
{
    stdio_init_all();
    gpio_init(PICO_DEFAULT_LED_PIN);
    gpio_set_dir(PICO_DEFAULT_LED_PIN, GPIO_OUT);

    while (true) {
        gpio_xor_mask(1u << PICO_DEFAULT_LED_PIN);
        puts("Pico devshell OK");
        sleep_ms(500);
    }
}
