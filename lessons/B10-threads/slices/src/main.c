/*
 * Lesson B10: two threads of the same priority that never wait.
 *
 * Each prints a line when it starts a job of 25 ms. Time slicing is on by
 * default: the kernel switches between them every 20 ms (the first turn
 * is 30 ms, see the README). Experiments:
 * no_slicing.conf, loop_yields.conf (slicing off, each thread calls
 * k_yield() after a job) and cooperative.conf (both at priority -1).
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

static void loop(void *name, void *p2, void *p3)
{
	for (int job = 1; ; job++) {
		LOG_INF("%s: job %d", (const char *)name, job);
		work(25);
#if defined(CONFIG_LOOP_YIELDS)
		k_yield();
#endif
	}
}

K_THREAD_DEFINE(a, 1024, loop, "a", NULL, NULL, CONFIG_LOOP_PRIORITY, 0, 0);
K_THREAD_DEFINE(b, 1024, loop, "b", NULL, NULL, CONFIG_LOOP_PRIORITY, 0, 0);

int main(void)
{
	/* The two threads start on their own; main has nothing to do. */
	return 0;
}
