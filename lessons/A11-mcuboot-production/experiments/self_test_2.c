/* Version 2 looks at its sensor: is the value possible? */
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

int self_test(void)
{
	int wind = 7; /* a real station would read its sensor here */

	k_msleep(10);
	printk("wind %d\n", wind);
	return wind >= 0 && wind < 60 ? 0 : -1;
}
