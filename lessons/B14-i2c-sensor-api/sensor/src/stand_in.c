/* native_sim only: the simulator has no room to measure, so this plays one.
 * Once a second it sets the emulated chip's temperature, a step higher (or
 * lower) each time. Its thread has a higher priority than main(), so the
 * new value is in place before each reading. */
#include <zephyr/kernel.h>
#include <zephyr/drivers/emul.h>
#include <zephyr/drivers/emul_sensor.h>

#define SHIFT 8	/* q31 with 8 integer bits: -256 to +256 degrees */

static void room(void *p1, void *p2, void *p3)
{
	const struct emul *chip = EMUL_DT_GET(DT_ALIAS(ambient));
	struct sensor_chan_spec temp = {.chan_type = SENSOR_CHAN_AMBIENT_TEMP, .chan_idx = 0};

	for (int n = 0;; n++) {
		int64_t milli = CONFIG_SENSOR_STAND_IN_START_MILLI +
				n * CONFIG_SENSOR_STAND_IN_STEP_MILLI;
		q31_t value = (q31_t)((milli << (31 - SHIFT)) / 1000);

		emul_sensor_backend_set_channel(chip, temp, &value, SHIFT);
		k_msleep(1000);
	}
}

K_THREAD_DEFINE(room_thread, 1024, room, NULL, NULL, NULL, -1, 0, 0);
