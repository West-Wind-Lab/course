/*
 * Lesson B11: two threads add to one counter.
 *
 * Threads a and b, at the same priority, each call add() fifty times. One
 * addition is three steps: read the counter, work out the new value (3 ms
 * of pretend work), write it back. Time slicing (20 ms, lesson B10) can
 * switch threads between the read and the write. Predict the total before
 * you run it.
 *
 * Kconfig chooses which add() is built: add_plain.c (the default),
 * add_mutex.c (experiments/mutex.conf) or add_atomic.c
 * (experiments/atomic.conf).
 */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>

#include "race.h"

LOG_MODULE_REGISTER(app, LOG_LEVEL_INF);

#define ADDS 50

/* Keep the CPU busy for about ms milliseconds, as real work would
 * (lesson B10): a millisecond of k_busy_wait() at a time.
 */
void work(int ms)
{
	for (int i = 0; i < ms; i++) {
		k_busy_wait(1000);
	}
}

static void adder(void *name, void *p2, void *p3)
{
	for (int i = 0; i < ADDS; i++) {
		add(name);
	}
	LOG_INF("%s: done", (const char *)name);
}

K_THREAD_DEFINE(a, 1024, adder, "a", NULL, NULL, 7, 0, 0);
K_THREAD_DEFINE(b, 1024, adder, "b", NULL, NULL, 7, 0, 0);

int main(void)
{
	/* Wait for both threads to finish, then print the total. */
	k_thread_join(a, K_FOREVER);
	k_thread_join(b, K_FOREVER);
	LOG_INF("main: counter = %d, expected %d", total(), 2 * ADDS);
	return 0;
}
