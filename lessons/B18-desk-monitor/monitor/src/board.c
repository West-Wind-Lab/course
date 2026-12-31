/*
 * Lesson B18: the only file that knows there is a board. It asks the
 * devicetree for three aliases, and each board's overlay in boards/ points
 * them at that board's parts. A board without them stops the build here,
 * with a message that says what is missing.
 *
 * SPDX-License-Identifier: Apache-2.0
 */
#include "monitor.h"

BUILD_ASSERT(DT_HAS_ALIAS(ambient),
	     "no ambient alias: give this board a temperature sensor in boards/");
BUILD_ASSERT(DT_HAS_ALIAS(status_led) && DT_HAS_ALIAS(alarm_led),
	     "no status-led or alarm-led alias: give this board two LEDs in boards/");

const struct device *const ambient = DEVICE_DT_GET(DT_ALIAS(ambient));
const struct gpio_dt_spec status_led = GPIO_DT_SPEC_GET(DT_ALIAS(status_led), gpios);
const struct gpio_dt_spec alarm_led = GPIO_DT_SPEC_GET(DT_ALIAS(alarm_led), gpios);
