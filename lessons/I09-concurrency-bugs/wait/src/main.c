#include <zephyr/kernel.h>

#define NETWORK BIT(0)
#define CLOCK   BIT(1)

K_EVENT_DEFINE(ready);
K_MSGQ_DEFINE(readings, sizeof(int), 4, 4);
K_SEM_DEFINE(stop, 0, 1);

static void uplink(void *a, void *b, void *c)
{
	struct k_poll_event events[] = {
		K_POLL_EVENT_INITIALIZER(K_POLL_TYPE_MSGQ_DATA_AVAILABLE,
					 K_POLL_MODE_NOTIFY_ONLY, &readings),
		K_POLL_EVENT_INITIALIZER(K_POLL_TYPE_SEM_AVAILABLE,
					 K_POLL_MODE_NOTIFY_ONLY, &stop),
	};
	int value;

	k_event_wait_all(&ready, NETWORK | CLOCK, false, K_FOREVER);
	printk("%3u ms  uplink: both ready\n", k_uptime_get_32());

	while (1) {
		k_poll(events, ARRAY_SIZE(events), K_FOREVER);
		if (k_sem_take(&stop, K_NO_WAIT) == 0) {
			printk("%3u ms  uplink: stops\n", k_uptime_get_32());
			return;
		}
		if (k_msgq_get(&readings, &value, K_NO_WAIT) == 0) {
			printk("%3u ms  uplink: sends %d\n", k_uptime_get_32(), value);
		}
		events[0].state = K_POLL_STATE_NOT_READY;
		events[1].state = K_POLL_STATE_NOT_READY;
	}
}

K_THREAD_DEFINE(t_uplink, 1024, uplink, NULL, NULL, NULL, 5, 0, 0);

int main(void)
{
	k_msleep(20);
	printk("%3u ms  network is up\n", k_uptime_get_32());
	k_event_post(&ready, NETWORK);
	k_msleep(20);
	printk("%3u ms  clock is set\n", k_uptime_get_32());
	k_event_post(&ready, CLOCK);
	for (int i = 1; i <= 2; i++) {
		k_msleep(20);
		k_msgq_put(&readings, &i, K_NO_WAIT);
	}
	k_msleep(20);
	printk("%3u ms  main: stop\n", k_uptime_get_32());
	k_sem_give(&stop);
	return 0;
}
