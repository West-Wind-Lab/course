#include <zephyr/kernel.h>

K_MUTEX_DEFINE(lock_a);
K_MUTEX_DEFINE(lock_b);

/* Work in pieces of 1 ms: time spent interrupted does not count. */
static void work(int ms)
{
	while (ms--) {
		k_busy_wait(1000);
	}
}

/* Holds B for 30 ms of work. */
static void low(void *a, void *b, void *c)
{
	k_mutex_lock(&lock_b, K_FOREVER);
	work(20);
	printk("%3u ms  low: priority %d\n", k_uptime_get_32(),
	       k_thread_priority_get(k_current_get()));
	work(10);
	k_mutex_unlock(&lock_b);
}

/* Holds A, and needs B. */
static void middle(void *a, void *b, void *c)
{
	k_mutex_lock(&lock_a, K_FOREVER);
	k_mutex_lock(&lock_b, K_FOREVER);
	k_mutex_unlock(&lock_b);
	k_mutex_unlock(&lock_a);
}

/* Needs A. */
static void high(void *a, void *b, void *c)
{
	uint32_t start = k_uptime_get_32();

	k_mutex_lock(&lock_a, K_FOREVER);
	printk("%3u ms  high: has the lock, after %u ms\n", k_uptime_get_32(),
	       k_uptime_get_32() - start);
	k_mutex_unlock(&lock_a);
}

/* Needs no lock, and works for 100 ms. */
static void busy(void *a, void *b, void *c)
{
	printk("%3u ms  busy: starts\n", k_uptime_get_32());
	work(100);
	printk("%3u ms  busy: done\n", k_uptime_get_32());
}

K_THREAD_DEFINE(t_low, 1024, low, NULL, NULL, NULL, 9, 0, 0);
K_THREAD_DEFINE(t_middle, 1024, middle, NULL, NULL, NULL, 8, 0, 5);
K_THREAD_DEFINE(t_high, 1024, high, NULL, NULL, NULL, 5, 0, 10);
K_THREAD_DEFINE(t_busy, 1024, busy, NULL, NULL, NULL, 7, 0, 15);
