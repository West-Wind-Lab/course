/* Our own system call: a fan (only a line of text here). */
#include <errno.h>
#include <zephyr/sys/printk.h>

#include "fan.h"

int z_impl_fan_speed(int percent)
{
	printk("fan: %d percent\n", percent);
	return 0;
}

#ifdef CONFIG_USERSPACE
#include <zephyr/internal/syscall_handler.h>

static inline int z_vrfy_fan_speed(int percent)
{
	if (percent < 0 || percent > 100) {
		return -EINVAL;
	}
	return z_impl_fan_speed(percent);
}

#include <zephyr/syscalls/fan_speed_mrsh.c>
#endif
