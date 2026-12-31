/* The weather of the simulator: the pressure falls, and the sensor pulls
 * its pin once a second.
 */
#include <bmp581_emul.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/drivers/gpio/gpio_emul.h>
#include <zephyr/kernel.h>

static void weather(void *a, void *b, void *c)
{
	const struct gpio_dt_spec pin = GPIO_DT_SPEC_GET(DT_NODELABEL(air), int_gpios);
	const struct emul *chip = EMUL_DT_GET(DT_NODELABEL(air));

	for (uint32_t pascal = 101300; pascal >= 99700; pascal -= 400) {
		k_msleep(1000);
		bmp581_emul_set_press_raw(chip, pascal * 64);
		gpio_emul_input_set(pin.port, pin.pin, 1);
		gpio_emul_input_set(pin.port, pin.pin, 0);
	}
}
K_THREAD_DEFINE(weather_id, 2048, weather, NULL, NULL, NULL, 5, 0, 0);
