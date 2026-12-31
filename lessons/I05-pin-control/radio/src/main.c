#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/uart.h>

#define RADIO DT_ALIAS(radio_uart)

int main(void)
{
	const struct device *radio = DEVICE_DT_GET(RADIO);
	const char *hello = "hello from the radio port\r\n";

	if (!device_is_ready(radio)) {
		printk("%s is not ready\n", radio->name);
		return 0;
	}
	printk("%s ready at %d baud\n", radio->name, DT_PROP(RADIO, current_speed));
	for (const char *c = hello; *c != '\0'; c++) {
		uart_poll_out(radio, *c);
	}
	return 0;
}
