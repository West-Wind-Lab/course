#include <zephyr/kernel.h>
#include <zephyr/zbus/zbus.h>

struct reading {
	uint32_t number;
	int32_t milli;
};

static void on_reading(const struct zbus_channel *chan)
{
	const struct reading *r = zbus_chan_const_msg(chan);

	printk("  listener         %u, in %s\n", r->number,
	       k_is_in_isr() ? "an interrupt" : k_thread_name_get(k_current_get()));
}

ZBUS_LISTENER_DEFINE(display, on_reading);
ZBUS_SUBSCRIBER_DEFINE(logger, 4);
ZBUS_MSG_SUBSCRIBER_DEFINE(uplink);

ZBUS_CHAN_DEFINE(readings, struct reading, NULL, NULL,
		 ZBUS_OBSERVERS(display, logger, uplink), ZBUS_MSG_INIT(0));

/* A subscriber hears that something changed, then reads the channel. */
static void log_thread(void *a, void *b, void *c)
{
	const struct zbus_channel *chan;
	struct reading r;

	while (zbus_sub_wait(&logger, &chan, K_FOREVER) == 0) {
		zbus_chan_read(chan, &r, K_FOREVER);
		printk("  subscriber       %u\n", r.number);
		k_msleep(20);
	}
}

/* A message subscriber gets a copy of every message. */
static void uplink_thread(void *a, void *b, void *c)
{
	const struct zbus_channel *chan;
	struct reading r;

	while (zbus_sub_wait_msg(&uplink, &chan, &r, K_FOREVER) == 0) {
		printk("  msg subscriber   %u\n", r.number);
		k_msleep(20);
	}
}

K_THREAD_DEFINE(t_log, 1024, log_thread, NULL, NULL, NULL, 5, 0, 0);
K_THREAD_DEFINE(t_uplink, 1024, uplink_thread, NULL, NULL, NULL, 5, 0, 0);

/* The same publish, from an interrupt: it must not wait. */
static void on_timer(struct k_timer *timer)
{
	struct reading r = {.number = 4, .milli = 24400};

	printk("publish 4\n");
	zbus_chan_pub(&readings, &r, K_NO_WAIT);
}

K_TIMER_DEFINE(tick, on_timer, NULL);

int main(void)
{
	k_msleep(10);
	for (uint32_t n = 1; n <= 3; n++) {
		struct reading r = {.number = n, .milli = 24000 + 100 * n};

		printk("publish %u\n", n);
		zbus_chan_pub(&readings, &r, K_FOREVER);
		k_msleep(5);
	}
	k_timer_start(&tick, K_MSEC(100), K_NO_WAIT);
	return 0;
}
