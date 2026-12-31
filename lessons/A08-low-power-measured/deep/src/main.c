/* Read, send, and switch almost everything off for a minute. */
#include <esp_sleep.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/poweroff.h>
#include <zephyr/sys/printk.h>

int main(void)
{
	printk("station: good morning\n");
	k_busy_wait(2000); /* read the wind and send it */
	esp_sleep_enable_timer_wakeup(60 * USEC_PER_SEC);
	sys_poweroff();
}
