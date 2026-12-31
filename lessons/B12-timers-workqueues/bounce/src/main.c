/*
 * Lesson B12: delayable work, reschedule against schedule (lesson B08's
 * debounce, played without a button).
 *
 * The thread "bouncer" plays a contact that bounces: edges at 0, 10, 20,
 * 35 and 50 ms. Each edge asks for the work item "settled" 30 ms later.
 * k_work_reschedule() moves the deadline at every edge, so settled runs
 * once, when the contact has been quiet; k_work_schedule() keeps a
 * deadline that is already set (experiments/schedule.conf).
 */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>

LOG_MODULE_REGISTER(app, LOG_LEVEL_INF);

static const int edges_ms[] = {0, 10, 20, 35, 50};

static void work(int ms)
{
	for (int i = 0; i < ms; i++) {
		k_busy_wait(1000);
	}
}

static void settled_fn(struct k_work *item)
{
	LOG_INF("settled: runs");
}

K_WORK_DELAYABLE_DEFINE(settled, settled_fn);

static void bounce(void *p1, void *p2, void *p3)
{
	for (int i = 0; i < (int)ARRAY_SIZE(edges_ms); i++) {
		if (i > 0) {
			work(edges_ms[i] - edges_ms[i - 1]);  /* until the next edge */
		}
		LOG_INF("edge %d", i + 1);
#if defined(CONFIG_BOUNCE_SCHEDULE)
		k_work_schedule(&settled, K_MSEC(30));
#else
		k_work_reschedule(&settled, K_MSEC(30));
#endif
	}
}

K_THREAD_DEFINE(bouncer, 1024, bounce, NULL, NULL, NULL, 7, 0, 0);
