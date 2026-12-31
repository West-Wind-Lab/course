/* Not our program: what somebody else sends to our board. */
#include <zephyr/sys/printk.h>

int main(void)
{
	printk("hello from a stranger\n");
	return 0;
}
