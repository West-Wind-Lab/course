/*
 * native_sim only: the fake PWM driver drives no pin. It is a test tool
 * (Zephyr's FFF fakes), so this file gives it the globals a test would,
 * and makes its set_cycles call log what it receives: the pretend LED.
 */
#include <zephyr/drivers/pwm/pwm_fake.h>
#include <zephyr/init.h>
#include <zephyr/logging/log.h>

LOG_MODULE_REGISTER(fake_led);

DEFINE_FFF_GLOBALS;

static int show_cycles(const struct device *dev, uint32_t channel, uint32_t period,
		       uint32_t pulse, pwm_flags_t flags)
{
	static uint32_t last = UINT32_MAX;

	if (pulse != last) {
		LOG_INF("channel %u: period %u cycles, pulse %u", channel, period, pulse);
		last = pulse;
	}
	return 0;
}

static int hook_up(void)
{
	fake_pwm_set_cycles_fake.custom_fake = show_cycles;
	return 0;
}

SYS_INIT(hook_up, APPLICATION, 0);
