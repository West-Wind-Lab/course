/*
 * Lesson B11: a timer signals a thread with a semaphore.
 *
 * The timer "sampler" expires every 100 ms. Its function runs in
 * interrupt context: it gives the semaphore "ready", one new sample. The
 * thread "consumer" takes it, waiting while there is none, and works on
 * the sample. Giving is allowed in an interrupt; locking a mutex is not.
 *
 * Kconfig: CONFIG_SIGNAL_WORK_MS, the consumer's time per sample, and
 * CONFIG_SIGNAL_LIMIT, the most the semaphore counts to
 * (experiments/slow.conf, experiments/slow_counted.conf).
 */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>
#include <zephyr/sys/atomic.h>

LOG_MODULE_REGISTER(app, LOG_LEVEL_INF);

/* Start at 0 (no sample yet), count up to CONFIG_SIGNAL_LIMIT. */
K_SEM_DEFINE(ready, 0, CONFIG_SIGNAL_LIMIT);

static atomic_t made;
static atomic_t lost;

static void work(int ms)
{
	for (int i = 0; i < ms; i++) {
		k_busy_wait(1000);
	}
}

/* Interrupt context: short, and nothing that waits. */
static void sample_due(struct k_timer *timer)
{
	atomic_inc(&made);
	if (k_sem_count_get(&ready) == CONFIG_SIGNAL_LIMIT) {
		atomic_inc(&lost);  /* full: k_sem_give() will not count it */
	}
	k_sem_give(&ready);
}

K_TIMER_DEFINE(sampler, sample_due, NULL);

static void consume(void *p1, void *p2, void *p3)
{
	for (int n = 1; ; n++) {
		k_sem_take(&ready, K_FOREVER);
		LOG_INF("consumer: sample %d (made %ld, waiting %u, lost %ld)", n,
			(long)atomic_get(&made), k_sem_count_get(&ready),
			(long)atomic_get(&lost));
		work(CONFIG_SIGNAL_WORK_MS);
	}
}

K_THREAD_DEFINE(consumer, 1024, consume, NULL, NULL, NULL, 7, 0, 0);

int main(void)
{
	k_timer_start(&sampler, K_MSEC(100), K_MSEC(100));
	return 0;
}
