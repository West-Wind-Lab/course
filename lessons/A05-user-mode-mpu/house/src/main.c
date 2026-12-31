/* The house: it owns the wind, the bell and the fan, and lets guests in. */
#include <zephyr/fatal.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

#include "guests.h"

int wind = 42;
K_SEM_DEFINE(bell, 0, 10);

K_THREAD_STACK_DEFINE(guest_stack, 1024);
static struct k_thread guest;

/* A user thread that breaks a rule ends alone; anything else stops the house. */
void k_sys_fatal_error_handler(unsigned int reason, const struct arch_esf *esf)
{
	k_tid_t who = k_current_get();

	if (who->base.user_options & K_USER) {
		printk("house: %s has to go\n", k_thread_name_get(who));
		return;
	}
	k_fatal_halt(reason);
}

static void invite(const char *name, k_thread_entry_t entry, bool may_ring)
{
	k_tid_t t = k_thread_create(&guest, guest_stack, K_THREAD_STACK_SIZEOF(guest_stack),
				    entry, NULL, NULL, NULL,
				    5, K_USER, K_FOREVER);

	k_thread_name_set(t, name);
	if (may_ring) {
		k_thread_access_grant(t, &bell);
	}
	k_thread_start(t);
	k_thread_join(t, K_FOREVER);
	printk("house: wind %d, bell %u, visits %d\n\n", wind, k_sem_count_get(&bell), visits);
}

int main(void)
{
#ifdef CONFIG_USERSPACE
	k_mem_domain_add_partition(&k_mem_domain_default, &guest_room);
#endif
	invite("clumsy", clumsy, false);
	invite("ringer", ringer, false);
	invite("ringer", ringer, true);
	invite("cooler", cooler, false);
	printk("house: still here\n");
	return 0;
}
