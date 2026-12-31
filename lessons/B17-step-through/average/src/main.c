#include <zephyr/kernel.h>

#define COUNT 4

struct meter {
	int32_t readings[COUNT]; /* thousandths of a degree */
	int32_t sum;
};

static struct meter desk = {
	.readings = {23900, 24100, 24300, 23700},
};

static int32_t average(struct meter *m)
{
	for (int i = 0; i < COUNT; i++) {
		m->sum += m->readings[i];
	}
	return m->sum / COUNT;
}

int main(void)
{
	for (int round = 1; round <= 3; round++) {
		int32_t mean = average(&desk);

		printk("round %d: %d.%02d C\n", round, mean / 1000, mean % 1000 / 10);
		k_msleep(500);
	}
	return 0;
}
