#include <zephyr/irq.h>
#include <zephyr/kernel.h>

static uint32_t start, late_us;

static uint32_t now_us(void)
{
	return k_cyc_to_us_floor32(k_cycle_get_32() - start);
}

static void on_timer(struct k_timer *timer)
{
	late_us = now_us();
}
K_TIMER_DEFINE(timer, on_timer, NULL);

static void measure(const char *what, bool locked)
{
	unsigned int key = 0;

	k_msleep(1); /* start on a tick */
	start = k_cycle_get_32();
	k_timer_start(&timer, K_MSEC(5), K_NO_WAIT);
	if (locked) {
		key = irq_lock();
	}
	k_busy_wait(12000);
	if (locked) {
		irq_unlock(key);
	}
	k_msleep(10);
	printk("%-22s callback after %u.%u ms\n", what, late_us / 1000, late_us % 1000 / 100);
}

int main(void)
{
	measure("busy thread", false);
	measure("busy, interrupts off", true);
	return 0;
}
