/* One thread waits for a semaphore, the other one gives it. */
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

K_SEM_DEFINE(ready, 0, 1);

static void waiter(void *a, void *b, void *c)
{
	while (1) {
		k_sem_take(&ready, K_FOREVER);
		printk("waiter: woke up\n");
	}
}

static void giver(void *a, void *b, void *c)
{
	while (1) {
		k_msleep(1000);
		printk("giver: give\n");
		k_sem_give(&ready);
		printk("giver: go on\n");
	}
}

K_THREAD_DEFINE(waiter_id, 1024, waiter, NULL, NULL, NULL, 3, 0, 0);
K_THREAD_DEFINE(giver_id, 1024, giver, NULL, NULL, NULL, 5, 0, 0);
