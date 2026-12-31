/*
 * native_sim only: nobody turns a knob in a simulator, so this thread
 * does, once a second, by setting the emulated ADC's input voltage.
 */
#include <zephyr/drivers/adc/adc_emul.h>
#include <zephyr/kernel.h>

#define USER DT_PATH(zephyr_user)

static const struct device *const adc = DEVICE_DT_GET(DT_IO_CHANNELS_CTLR(USER));

static void turn_knob(void *a, void *b, void *c)
{
	for (int mv = 0; mv <= CONFIG_DIMMER_FULL_MV; mv += CONFIG_KNOB_STAND_IN_STEP_MV) {
		adc_emul_const_value_set(adc, DT_IO_CHANNELS_INPUT(USER), mv);
		k_msleep(1000);
	}
}

K_THREAD_DEFINE(knob_hand, 1024, turn_knob, NULL, NULL, NULL, -1, 0, 0);
