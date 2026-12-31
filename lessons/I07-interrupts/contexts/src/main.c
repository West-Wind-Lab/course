#include <zephyr/drivers/counter.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/drivers/gpio/gpio_emul.h>
#include <zephyr/kernel.h>

static void where(const char *who)
{
	printk("%-14s %s\n", who,
	       k_is_in_isr() ? "interrupt" : k_thread_name_get(k_current_get()));
}

static void on_timer(struct k_timer *timer)
{
	where("timer");
}
K_TIMER_DEFINE(timer, on_timer, NULL);

static void on_work(struct k_work *work)
{
	where("work item");
}
K_WORK_DEFINE(work, on_work);

static void on_late_work(struct k_work *work)
{
	where("delayed work");
}
K_WORK_DELAYABLE_DEFINE(late_work, on_late_work);

static void on_edge(const struct device *port, struct gpio_callback *cb, gpio_port_pins_t pins)
{
	where("gpio edge");
}

static void on_alarm(const struct device *dev, uint8_t chan, uint32_t ticks, void *data)
{
	where("counter alarm");
}

int main(void)
{
	const struct device *port = DEVICE_DT_GET(DT_NODELABEL(gpio0));
	const struct device *counter = DEVICE_DT_GET(DT_NODELABEL(counter0));
	static struct gpio_callback cb;
	struct counter_alarm_cfg alarm = {.callback = on_alarm};

	where("main");

	k_timer_start(&timer, K_MSEC(10), K_NO_WAIT);
	k_msleep(20);

	k_work_submit(&work);
	k_msleep(20);
	k_work_schedule(&late_work, K_MSEC(10));
	k_msleep(20);

	gpio_pin_configure(port, 5, GPIO_INPUT);
	gpio_init_callback(&cb, on_edge, BIT(5));
	gpio_add_callback(port, &cb);
	gpio_pin_interrupt_configure(port, 5, GPIO_INT_EDGE_RISING);
	gpio_emul_input_set(port, 5, 1);
	k_msleep(20);

	counter_start(counter);
	alarm.ticks = counter_us_to_ticks(counter, 10000);
	counter_set_channel_alarm(counter, 0, &alarm);
	k_msleep(50);
	return 0;
}
