/*
 * A dimmer: read a knob with the ADC, set an LED's brightness with PWM.
 * Both come from the devicetree: the LED is the alias pwm-led0, the knob
 * the first io-channels entry of the zephyr,user node.
 */
#include <zephyr/drivers/adc.h>
#include <zephyr/drivers/pwm.h>
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>

LOG_MODULE_REGISTER(app);

static const struct pwm_dt_spec led = PWM_DT_SPEC_GET(DT_ALIAS(pwm_led0));
static const struct adc_dt_spec knob = ADC_DT_SPEC_GET(DT_PATH(zephyr_user));

/* The LED alone: brighter in steps, then dark again. */
static void fade(void)
{
	const uint32_t step = led.period / CONFIG_DIMMER_FADE_STEPS;
	uint32_t pulse = 0;

	while (1) {
		pwm_set_pulse_dt(&led, pulse);
		pulse = pulse + step <= led.period ? pulse + step : 0;
		k_msleep(CONFIG_DIMMER_FADE_STEP_MS);
	}
}

/* The knob's voltage, as a share of the period. */
static void follow_knob(void)
{
	uint16_t raw;
	struct adc_sequence sequence = {
		.buffer = &raw,
		.buffer_size = sizeof(raw),
	};
	int last = -1;

	if (!adc_is_ready_dt(&knob) || adc_channel_setup_dt(&knob) < 0 ||
	    adc_sequence_init_dt(&knob, &sequence) < 0) {
		LOG_ERR("cannot set up the knob");
		return;
	}
	LOG_INF("knob: %u bits, full at %d mV", knob.resolution, CONFIG_DIMMER_FULL_MV);

	while (1) {
		if (adc_read_dt(&knob, &sequence) < 0) {
			LOG_ERR("cannot read the knob");
			return;
		}

		int32_t mv = raw;

		adc_raw_to_millivolts_dt(&knob, &mv);
		uint32_t pulse = (uint64_t)led.period * CLAMP(mv, 0, CONFIG_DIMMER_FULL_MV) /
				 CONFIG_DIMMER_FULL_MV;

		pwm_set_pulse_dt(&led, pulse);
		if (raw != last) {
			LOG_INF("knob %u, %d mV: pulse %u ns, %u%%", raw, mv, pulse,
				100 * pulse / led.period);
			last = raw;
		}
		k_msleep(CONFIG_DIMMER_INTERVAL_MS);
	}
}

int main(void)
{
	if (!pwm_is_ready_dt(&led)) {
		LOG_ERR("LED not ready");
		return 0;
	}
	LOG_INF("LED period %u ns", led.period);

	if (IS_ENABLED(CONFIG_DIMMER_FADE)) {
		fade();
	} else {
		follow_knob();
	}
	return 0;
}
