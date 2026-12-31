/* FreeRTOS on an STM32: a bigger number is more urgent, a stack in words. */
xTaskCreate(motor, "motor", 128, NULL, 3, NULL);
xTaskCreate(logger, "logger", 128, NULL, 1, NULL);
