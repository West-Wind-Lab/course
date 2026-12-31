/* Who runs before main? One function at each init level. */
#include <zephyr/init.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

#include "light.h"

volatile int lucky = 7;
int calls;

static int early(void)
{
	calls++;
	printk("early\n");
	return 0;
}

static int before_kernel(void)
{
	calls++;
	printk("before the kernel\n");
	return 0;
}

static int after_kernel(void)
{
	calls++;
	printk("after the kernel, in %s\n", k_thread_name_get(k_current_get()));
	return 0;
}

static int application(void)
{
	calls++;
	printk("application\n");
	return 0;
}

SYS_INIT(early, EARLY, 0);
SYS_INIT(before_kernel, PRE_KERNEL_2, 0);
SYS_INIT(after_kernel, POST_KERNEL, 0);
SYS_INIT(application, APPLICATION, 0);

int main(void)
{
	printk("main: %d calls before me\n", calls);
	printk("lucky: %d\n", lucky);

	STRUCT_SECTION_FOREACH(light, l) {
		printk("light: %s, pin %d\n", l->name, l->pin);
	}
	return 0;
}
