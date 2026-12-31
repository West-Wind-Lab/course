#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

static void work(void *name, void *unused1, void *unused2)
{
	volatile uint32_t sum = 0;

	printk("%s starts on core %d\n", (const char *)name, arch_curr_cpu()->id);
	for (uint32_t i = 0; i < 600000000; i++) {
		sum += i;
	}
}

/* started in main() */
K_THREAD_DEFINE(first, 2048, work, "the first thread", NULL, NULL, 5, 0, -1);
K_THREAD_DEFINE(second, 2048, work, "the second thread", NULL, NULL, 5, 0, -1);

int main(void)
{
	int64_t start = k_uptime_get();

#ifdef CONFIG_APP_ONE_CORE
	k_thread_cpu_pin(first, 0);
	k_thread_cpu_pin(second, 0);
#endif
	k_thread_start(first);
	k_thread_start(second);

	k_thread_join(first, K_FOREVER);
	k_thread_join(second, K_FOREVER);
	printk("both done after %d ms\n", (int)k_uptime_delta(&start));
	return 0;
}
