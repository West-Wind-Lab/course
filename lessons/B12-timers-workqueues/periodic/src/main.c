/*
 * Lesson B12: a thread that should do something every 100 ms.
 *
 * The first way sleeps 100 ms after each turn: the turn's own work and the
 * sleep add up, so the turns drift later. The second way starts a periodic
 * k_timer and waits for it with k_timer_status_sync(): the timer keeps its
 * own rhythm, and the turns stay on it.
 *
 * Kconfig: CONFIG_PERIODIC_SLEEP or CONFIG_PERIODIC_TIMER
 * (experiments/timer.conf), and CONFIG_PERIODIC_WORK_MS, the work in each
 * turn (experiments/slow.conf).
 */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>

LOG_MODULE_REGISTER(app, LOG_LEVEL_INF);

static void work(int ms)
{
	for (int i = 0; i < ms; i++) {
		k_busy_wait(1000);
	}
}

static void turn(int n)
{
	LOG_INF("turn %d", n);
	work(CONFIG_PERIODIC_WORK_MS);
}

#if defined(CONFIG_PERIODIC_SLEEP)

static void run(void *p1, void *p2, void *p3)
{
	for (int n = 1; ; n++) {
		turn(n);
		k_msleep(100);
	}
}

#else

/* No expiry function: the thread waits for the timer itself. */
K_TIMER_DEFINE(period, NULL, NULL);

static void run(void *p1, void *p2, void *p3)
{
	k_timer_start(&period, K_MSEC(100), K_MSEC(100));
	for (int n = 1; ; n++) {
		/* How many times the timer expired since the last call. */
		uint32_t expired = k_timer_status_sync(&period);

		if (expired > 1) {
			LOG_WRN("missed %u", expired - 1);
		}
		turn(n);
	}
}

#endif

K_THREAD_DEFINE(periodic, 1024, run, NULL, NULL, NULL, 7, 0, 0);
