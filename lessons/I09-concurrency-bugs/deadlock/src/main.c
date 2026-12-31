#include <zephyr/kernel.h>

K_MUTEX_DEFINE(sensor_lock);
K_MUTEX_DEFINE(display_lock);

static void use_both(struct k_mutex *first, struct k_mutex *second)
{
	for (int i = 0; i < 3; i++) {
		k_mutex_lock(first, K_FOREVER);
		if (CONFIG_PAUSE_MS > 0) {
			k_msleep(CONFIG_PAUSE_MS);
		}
		k_mutex_lock(second, K_FOREVER);
		printk("%s: round %d\n", k_thread_name_get(k_current_get()), i + 1);
		k_mutex_unlock(second);
		k_mutex_unlock(first);
	}
}

static void show(void *a, void *b, void *c)
{
	use_both(&sensor_lock, &display_lock);
}

static void adjust(void *a, void *b, void *c)
{
	if (IS_ENABLED(CONFIG_SAME_ORDER)) {
		use_both(&sensor_lock, &display_lock);
	} else {
		use_both(&display_lock, &sensor_lock);
	}
}

K_THREAD_DEFINE(t_show, 1024, show, NULL, NULL, NULL, 5, 0, 0);
K_THREAD_DEFINE(t_adjust, 1024, adjust, NULL, NULL, NULL, 5, 0, 0);

static void print_state(const struct k_thread *thread, void *user_data)
{
	char state[32];

	printk("  %-10s %s\n", k_thread_name_get((k_tid_t)thread),
	       k_thread_state_str((k_tid_t)thread, state, sizeof(state)));
}

int main(void)
{
	k_msleep(1000);
	printk("after one second:\n");
	k_thread_foreach(print_state, NULL);
	return 0;
}
