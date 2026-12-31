/*
 * Lesson B10: a busy thread starves a less urgent one.
 *
 * busy (priority 5) works in jobs of 100 ms and never waits; quiet
 * (priority 7) wants to say hello every 200 ms. Experiments:
 * busy_yields.conf (busy calls k_yield() after each job) and
 * busy_sleeps.conf (busy sleeps for 10 ms after each job).
 */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>

LOG_MODULE_REGISTER(app, LOG_LEVEL_INF);

/* Keep the CPU busy for about ms milliseconds, as real work would.
 * k_busy_wait() spins without giving the CPU away. A millisecond at a
 * time, so a thread switched out in the middle still does all its work.
 */
static void work(int ms)
{
	for (int i = 0; i < ms; i++) {
		k_busy_wait(1000);
	}
}

static void busy_loop(void *p1, void *p2, void *p3)
{
	for (int job = 1; ; job++) {
		work(100);
		LOG_INF("busy: job %d done", job);
#if defined(CONFIG_BUSY_YIELDS)
		k_yield();
#elif defined(CONFIG_BUSY_SLEEPS)
		k_msleep(10);
#endif
	}
}

static void quiet_loop(void *p1, void *p2, void *p3)
{
	while (1) {
		LOG_INF("quiet: hello");
		k_msleep(200);
	}
}

K_THREAD_DEFINE(busy, 1024, busy_loop, NULL, NULL, NULL, 5, 0, 0);
K_THREAD_DEFINE(quiet, 1024, quiet_loop, NULL, NULL, NULL, 7, 0, 0);

int main(void)
{
	/* The two threads start on their own; main has nothing to do. */
	return 0;
}
