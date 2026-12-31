#include <zephyr/kernel.h>

K_SEM_DEFINE(gate, 0, 1);

static void sleeper(void *a, void *b, void *c)
{
	k_sleep(K_SECONDS(1));
}

static void waiter(void *a, void *b, void *c)
{
	k_sem_take(&gate, K_FOREVER);
}

static void ready(void *a, void *b, void *c)
{
	printk("ready: my turn at last\n");
}

static void ender(void *a, void *b, void *c)
{
}

/* main has priority 0: the first three run before it looks, "ready" cannot */
K_THREAD_DEFINE(t_sleeper, 1024, sleeper, NULL, NULL, NULL, -1, 0, 0);
K_THREAD_DEFINE(t_waiter, 1024, waiter, NULL, NULL, NULL, -1, 0, 0);
K_THREAD_DEFINE(t_ender, 1024, ender, NULL, NULL, NULL, -1, 0, 0);
K_THREAD_DEFINE(t_ready, 1024, ready, NULL, NULL, NULL, 5, 0, 0);

static void show(k_tid_t thread)
{
	char state[32];

	printk("%-10s %s\n", k_thread_name_get(thread),
	       k_thread_state_str(thread, state, sizeof(state)));
}

int main(void)
{
	const k_tid_t all[] = {k_current_get(), t_ready, t_sleeper, t_waiter, t_ender};

	ARRAY_FOR_EACH(all, i) {
		show(all[i]);
	}

	printk("-- suspend t_ready, give the semaphore\n");
	k_thread_suspend(t_ready);
	k_sem_give(&gate);
	show(t_ready);
	show(t_waiter);

	printk("-- resume t_ready, then main sleeps\n");
	k_thread_resume(t_ready);
	show(t_ready);
	k_msleep(10);
	show(t_ready);
	return 0;
}
