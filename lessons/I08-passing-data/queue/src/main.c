#include <zephyr/kernel.h>

struct reading {
	uint32_t number;
	int32_t milli;
};

K_MSGQ_DEFINE(readings, sizeof(struct reading), 4, 4);

static atomic_t lost;

/* Every 10 ms a reading; it never waits for room. */
static void sensor(void *a, void *b, void *c)
{
	for (uint32_t n = 1; n <= 10; n++) {
		struct reading r = {.number = n, .milli = 24000 + 100 * n};

		if (k_msgq_put(&readings, &r, K_NO_WAIT) != 0) {
			atomic_inc(&lost);
			printk("%3u ms  no room for %u\n", k_uptime_get_32(), n);
		}
		r.milli = 0; /* the queue holds a copy: this changes nothing */
		k_sleep(K_TIMEOUT_ABS_MS(10 * n));
	}
}

/* Needs 25 ms for each one. */
static void uplink(void *a, void *b, void *c)
{
	struct reading r;

	while (k_msgq_get(&readings, &r, K_MSEC(200)) == 0) {
		printk("%3u ms  sent %2u: %d.%d C, %u waiting\n", k_uptime_get_32(), r.number,
		       r.milli / 1000, r.milli % 1000 / 100, k_msgq_num_used_get(&readings));
		k_msleep(25);
	}
	printk("lost %d of 10\n", (int)atomic_get(&lost));
}

K_THREAD_DEFINE(t_sensor, 1024, sensor, NULL, NULL, NULL, 5, 0, 0);
K_THREAD_DEFINE(t_uplink, 1024, uplink, NULL, NULL, NULL, 6, 0, 0);
