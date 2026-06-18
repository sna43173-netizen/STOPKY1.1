#include "main.h"
#include "milis.h"
#include <stdbool.h>
#include <stm8s.h>
// #include "delay.h"
#include "sonboard.h"
#include "uart1.h"
#include <stdio.h>


// Nucleo Kit
#ifdef STM8S208
#define LED_PORT GPIOC
#define LED_PIN GPIO_PIN_5
#define BTN_PORT GPIOE
#define BTN_PIN GPIO_PIN_4
#endif


void init(void)
{
    CLK_HSIPrescalerConfig(CLK_PRESCALER_HSIDIV1); // taktovani MCU na 16MHz
    init_milis();
    init_uart1();

    GPIO_Init(SB_LED3_PORT, SB_LED3_PIN, GPIO_MODE_OUT_PP_LOW_SLOW);
    GPIO_Init(SB_S1_PORT, SB_S1_PIN, GPIO_MODE_IN_PU_NO_IT);
    GPIO_Init(SB_S2_PORT, SB_S2_PIN, GPIO_MODE_IN_PU_NO_IT);
}


int main(void)
{
    uint32_t start = 0;
    uint32_t cas = 0;
    uint32_t vypis = 0;

    int stopky = 0;

    init();
      printf("Stopky READY\r\n");

    while(1)
    {
        if(PUSH(SB_S1))
        {
            stopky = 1;
            start = milis();

            LOW(SB_LED3);

            printf("START\r\n");

            while(PUSH(SB_S1));
        }

        if(PUSH(SB_S2))
        {
            stopky = 0;

            HIGH(SB_LED3);
            
            printf("STOP\r\n");

            while(PUSH(SB_S2));
        }

        if(stopky == 1)
        {
            cas = milis() - start;

            if(milis() - vypis > 1000)
            {
                vypis = milis();

                printf("Cas: %lu s\r\n", cas / 1000);
            }
        }
    }
}

/*-------------------------------  Assert -----------------------------------*/
#include "__assert__.h"
