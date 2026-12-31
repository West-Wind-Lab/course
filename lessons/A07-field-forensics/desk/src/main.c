/* Two bugs to find at the desk, not on the mountain. */
#include <stdlib.h>
#include <string.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/__assert.h>
#include <zephyr/sys/printk.h>

static int average(const int *sample, int count)
{
	int sum = 0;

	__ASSERT(count > 0, "no samples");
	for (int i = 0; i < count; i++) {
		sum += sample[i];
	}
	return count > 0 ? sum / count : 0;
}

int main(void)
{
	char *name = malloc(8);

	strcpy(name, "mountain"); /* eight letters, and a zero at the end */
	printk("station: %s\n", name);
	free(name);

	printk("station: wind %d\n", average(NULL, 0));
	return 0;
}
