/*
 * Lesson B10: which thread runs next?
 *
 * Three threads, all ready at the same moment, with priorities 7, 5 and 6
 * (a lower number is more urgent). Predict the order of the lines before
 * you run it. b also sleeps for 30 ms in the middle of its job.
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

static void thread_a(void *p1, void *p2, void *p3)
{
	LOG_INF("a: start");
	work(50);
	LOG_INF("a: done");
}

static void thread_b(void *p1, void *p2, void *p3)
{
	LOG_INF("b: start");
	work(10);
	LOG_INF("b: sleep for 30 ms");
	k_msleep(30);
	LOG_INF("b: awake");
	work(10);
	LOG_INF("b: done");
}

static void thread_c(void *p1, void *p2, void *p3)
{
	LOG_INF("c: start");
	work(20);
	LOG_INF("c: done");
}

K_THREAD_DEFINE(a, 1024, thread_a, NULL, NULL, NULL, 7, 0, 0);
K_THREAD_DEFINE(b, 1024, thread_b, NULL, NULL, NULL, 5, 0, 0);
K_THREAD_DEFINE(c, 1024, thread_c, NULL, NULL, NULL, 6, 0, 0);

int main(void)
{
	LOG_INF("main: start, then return");
	return 0;
}
