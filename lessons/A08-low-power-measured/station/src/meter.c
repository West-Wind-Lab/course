/* How long did the processor run, sleep and stop? */
#include <zephyr/kernel.h>
#include <zephyr/pm/pm.h>
#include <zephyr/sys/printk.h>

#include "meter.h"

static k_thread_runtime_stats_t before;
static uint64_t stopped;
static uint32_t stops, entered;

#ifdef CONFIG_PM
static void enter(enum pm_state state)
{
	entered = k_cycle_get_32();
}

static void leave(enum pm_state state)
{
	stopped += k_cycle_get_32() - entered;
	stops++;
}
static struct pm_notifier notifier = {.state_entry = enter, .state_exit = leave};
#endif

void meter_start(void)
{
#ifdef CONFIG_PM
	pm_notifier_register(&notifier);
#endif
	k_thread_runtime_stats_all_get(&before);
}

void meter_print(void)
{
	k_thread_runtime_stats_t now;

	k_thread_runtime_stats_all_get(&now);
	uint64_t idle = now.idle_cycles - before.idle_cycles;
	uint64_t run = now.execution_cycles - before.execution_cycles - idle;

	printk("run %u us, sleep %u us, stop %u us, %u stops\n", (uint32_t)k_cyc_to_us_near64(run),
	       (uint32_t)k_cyc_to_us_near64(idle - stopped), (uint32_t)k_cyc_to_us_near64(stopped), stops);
}
