/*
 * Lesson B08: the button as an interrupt. The callback counts each press
 * and wakes main(), which prints it. No debouncing yet: watch the count.
 *
 * SPDX-License-Identifier: Apache-2.0
 */
#include <zephyr/kernel.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/sys/printk.h>

static const struct gpio_dt_spec button = GPIO_DT_SPEC_GET(DT_ALIAS(sw0), gpios);
static struct gpio_callback button_cb;
static K_SEM_DEFINE(pressed, 0, K_SEM_MAX_LIMIT);
static atomic_t presses;
static bool in_isr;

/*
 * The lesson's two experiments, both wrong on purpose. They do nothing
 * unless experiments/sleep_in_callback.conf or wait_in_callback.conf
 * turns one on.
 */
#if defined(CONFIG_EXPERIMENT_WAIT)
static K_SEM_DEFINE(never_given, 0, 1);
#endif

static void experiments(void)
{
#if defined(CONFIG_EXPERIMENT_SLEEP)
	k_msleep(5);
#elif defined(CONFIG_EXPERIMENT_WAIT)
	k_sem_take(&never_given, K_FOREVER);
#endif
}

static void on_press(const struct device *port, struct gpio_callback *cb,
		     gpio_port_pins_t pins)
{
	atomic_inc(&presses);
	in_isr = k_is_in_isr();
	k_sem_give(&pressed);
	experiments();
}

int main(void)
{
	if (!gpio_is_ready_dt(&button)) {
		printk("Button not ready\n");
		return 0;
	}
	gpio_pin_configure_dt(&button, GPIO_INPUT);
	gpio_pin_interrupt_configure_dt(&button, GPIO_INT_EDGE_TO_ACTIVE);
	gpio_init_callback(&button_cb, on_press, BIT(button.pin));
	gpio_add_callback(button.port, &button_cb);
	printk("Waiting for the button on %s\n", CONFIG_BOARD_TARGET);

	while (1) {
		k_sem_take(&pressed, K_FOREVER);
		printk("press %ld at %u ms, in an interrupt: %s\n",
		       (long)atomic_get(&presses), k_uptime_get_32(),
		       in_isr ? "yes" : "no");
	}
	return 0;
}
