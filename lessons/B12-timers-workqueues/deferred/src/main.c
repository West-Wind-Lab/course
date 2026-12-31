/*
 * Lesson B12: a timer hands its work to a thread.
 *
 * The timer "beat" expires every 100 ms. Its function runs in interrupt
 * context (lesson B11), so it only submits the work item "blink", and the
 * system work queue's thread, "sysworkq", runs blink's function soon after.
 *
 * With CONFIG_DEFERRED_SLOW_MS, the third expiry also submits "report", a
 * long job, to the same queue (experiments/slow_item.conf); with
 * CONFIG_DEFERRED_OWN_QUEUE, to a queue of our own, "slow_q"
 * (experiments/own_queue.conf).
 */
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>
#include <zephyr/sys/atomic.h>

LOG_MODULE_REGISTER(app, LOG_LEVEL_INF);

/* Submits that found blink still waiting in its queue. */
static atomic_t ignored;

static void work(int ms)
{
	for (int i = 0; i < ms; i++) {
		k_busy_wait(1000);
	}
}

/* Runs in a work queue's thread: it may take time, and even wait. */
static void blink_fn(struct k_work *item)
{
	static int n;

	n++;
	LOG_INF("blink %d in %s, ignored %ld", n,
		k_thread_name_get(k_current_get()),
		(long)atomic_get(&ignored));
}

K_WORK_DEFINE(blink, blink_fn);

static void report_fn(struct k_work *item)
{
	LOG_INF("report: start in %s", k_thread_name_get(k_current_get()));
	work(CONFIG_DEFERRED_SLOW_MS);
	LOG_INF("report: done");
}

K_WORK_DEFINE(report, report_fn);

#if defined(CONFIG_DEFERRED_OWN_QUEUE)
K_THREAD_STACK_DEFINE(slow_stack, 1024);
static struct k_work_q slow_q;
#endif

/* Interrupt context: hand the work over and return. */
static void beat_due(struct k_timer *timer)
{
	static int beats;

	/* 0: blink is still queued from before, so nothing is added. */
	if (k_work_submit(&blink) == 0) {
		atomic_inc(&ignored);
	}
	if (++beats == 3 && CONFIG_DEFERRED_SLOW_MS > 0) {
#if defined(CONFIG_DEFERRED_OWN_QUEUE)
		k_work_submit_to_queue(&slow_q, &report);
#else
		k_work_submit(&report);
#endif
	}
}

K_TIMER_DEFINE(beat, beat_due, NULL);

int main(void)
{
#if defined(CONFIG_DEFERRED_OWN_QUEUE)
	/* A thread for the queue: its stack, priority 10, and a name. */
	struct k_work_queue_config cfg = { .name = "slow_q" };

	k_work_queue_start(&slow_q, slow_stack, K_THREAD_STACK_SIZEOF(slow_stack), 10, &cfg);
#endif
	k_timer_start(&beat, K_MSEC(100), K_MSEC(100));
	return 0;
}
