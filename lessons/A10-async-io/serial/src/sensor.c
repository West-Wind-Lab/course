/* The wind sensor of the simulator: a line now and then. */
#include <string.h>
#include <zephyr/drivers/serial/uart_emul.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/kernel.h>

static void sensor(void *a, void *b, void *c)
{
	static const struct {
		int after_ms;
		const char *line;
	} says[] = {
		{1200, "wind 10.4\n"}, {1900, "wind 12.6\n"}, {600, "wind 13.1\n"},
	};

	for (size_t i = 0; i < ARRAY_SIZE(says); i++) {
		k_msleep(says[i].after_ms);
		uart_emul_put_rx_data(DEVICE_DT_GET(DT_ALIAS(wind)), says[i].line,
				      strlen(says[i].line));
	}
}
K_THREAD_DEFINE(sensor_id, 1024, sensor, NULL, NULL, NULL, 5, 0, 0);
