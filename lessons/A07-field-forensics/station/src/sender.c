/* A thread that waits for an answer that never comes, and its watchdog. */
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>
#include <zephyr/task_wdt/task_wdt.h>

#include "station.h"

static K_SEM_DEFINE(answer, 0, 1);

static void stuck(int channel, void *thread)
{
	printk("watchdog: %s is stuck\n", k_thread_name_get(thread));
	k_panic();
}

static void sender(void *a, void *b, void *c)
{
	int channel = task_wdt_add(3000, stuck, k_current_get());

	while (1) {
		task_wdt_feed(channel);
		printk("sender: hello?\n");
		k_sem_take(&answer, K_FOREVER);
	}
}

static K_THREAD_STACK_DEFINE(sender_stack, 1024);
static struct k_thread sender_thread;

void start_sender(void)
{
	task_wdt_init(NULL);
	k_thread_create(&sender_thread, sender_stack, K_THREAD_STACK_SIZEOF(sender_stack),
			sender, NULL, NULL, NULL, 5, 0, K_FOREVER);
	k_thread_name_set(&sender_thread, "sender");
	k_thread_start(&sender_thread);
}
