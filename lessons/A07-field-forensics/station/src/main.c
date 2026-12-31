/* A wind station that crashes in its third minute. */
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

#include "station.h"

static const int samples[3][4] = {{4, 5, 6, 5}, {7, 8, 7, 6}};
static const int counts[3] = {4, 4, 0}; /* then ice stops the sensor */

static __noinline int average(const int *sample, int count)
{
	int sum = 0;

	for (int i = 0; i < count; i++) {
		sum += sample[i];
	}
	return sum / count;
}

int main(void)
{
	send_dump_home();

	if (IS_ENABLED(CONFIG_TASK_WDT)) {
		start_sender();
		return 0;
	}
	for (int minute = 0; minute < 3; minute++) {
		k_msleep(100); /* stands for a minute */
		printk("station: wind %d\n", average(samples[minute], counts[minute]));
	}
	return 0;
}
