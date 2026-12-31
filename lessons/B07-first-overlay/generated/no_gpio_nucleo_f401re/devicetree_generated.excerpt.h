/*
 * Excerpt from build/zephyr/include/generated/zephyr/devicetree_generated.h
 * of the Nucleo build without CONFIG_GPIO (logs/no_gpio_nucleo_f401re.log):
 * line 10, then lines 35 to 42 of 22296. The link error names ordinals 28 and 29.
 */
 * Node dependency ordering (ordinal and path):
 *   24  /soc/i2c@40005400
 *   25  /smbus1
 *   26  /soc/i2c@40005800
 *   27  /smbus2
 *   28  /soc/pin-controller@40020000/gpio@40020000
 *   29  /soc/pin-controller@40020000/gpio@40020800
 *   30  /soc/pin-controller@40020000/i2c3_scl_pa8
 *   31  /soc/pin-controller@40020000/i2c3_sda_pc9
