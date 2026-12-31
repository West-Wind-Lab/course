#include <zephyr/kernel.h>
#include <tracing_user.h>

static struct {
	uint32_t us;
	const char *name;
} log[40];
static size_t used;
static bool on;

/* The kernel calls this each time it puts a thread on the CPU. Not
 * k_current_get(): its cached answer is set only once a thread has started. */
void sys_trace_thread_switched_in_user(void)
{
	if (on && used < ARRAY_SIZE(log)) {
		log[used].us = k_cyc_to_us_floor32(k_cycle_get_32());
		log[used++].name = k_thread_name_get(k_sched_current_thread_query());
	}
}

static void worker(void *a, void *b, void *c)
{
	k_busy_wait(50 * USEC_PER_MSEC);
}

static void urgent(void *a, void *b, void *c)
{
	k_busy_wait(5 * USEC_PER_MSEC);
}

K_THREAD_DEFINE(A, 1024, worker, NULL, NULL, NULL, 5, 0, 10);
K_THREAD_DEFINE(B, 1024, worker, NULL, NULL, NULL, 5, 0, 10);
K_THREAD_DEFINE(C, 1024, worker, NULL, NULL, NULL, 5, 0, 10);
K_THREAD_DEFINE(urgent_id, 1024, urgent, NULL, NULL, NULL, 1, 0, 20);

int main(void)
{
	k_thread_name_set(urgent_id, "urgent");
	on = true;
	k_msleep(300);
	on = false;
	for (size_t i = 0; i < used; i++) {
		printk("%3u.%u ms  %s\n", log[i].us / 1000, log[i].us % 1000 / 100,
		       log[i].name);
	}
	return 0;
}
