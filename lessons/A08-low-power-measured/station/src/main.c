/* A wind station that works for two milliseconds, once a second. */
#include <zephyr/kernel.h>

#include "meter.h"

#ifdef CONFIG_POLL_BUTTON
static void button(void *a, void *b, void *c)
{
	while (1) {
		k_usleep(500); /* look at the button, again and again */
	}
}
K_THREAD_DEFINE(button_thread, 1024, button, NULL, NULL, NULL, 5, 0, 0);
#endif

int main(void)
{
	meter_start();
	for (int second = 0; second < 10; second++) {
		k_busy_wait(2000); /* read the wind and send it */
		k_msleep(998);
	}
	meter_print();
	return 0;
}
