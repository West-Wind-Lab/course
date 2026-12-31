/* The motor is urgent, the logger can wait. Both get work at the same time. */
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

static void motor(void *a, void *b, void *c)
{
	while (1) {
		printk("motor: at %lld ms\n", k_uptime_get());
		k_msleep(1000);
	}
}

static void logger(void *a, void *b, void *c)
{
	while (1) {
		k_busy_wait(300000); /* 0.3 s of work */
		printk("logger: at %lld ms\n", k_uptime_get());
		k_msleep(700);
	}
}

K_THREAD_DEFINE(motor_id, CONFIG_APP_STACK, motor, NULL, NULL, NULL,
		CONFIG_APP_MOTOR_PRIORITY, 0, 1000);
K_THREAD_DEFINE(logger_id, CONFIG_APP_STACK, logger, NULL, NULL, NULL,
		CONFIG_APP_LOGGER_PRIORITY, 0, 1000);
