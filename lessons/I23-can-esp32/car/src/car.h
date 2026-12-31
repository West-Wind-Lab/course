/* What the engine and the dashboard agree on. A smaller ID goes first. */
#pragma once

#include <zephyr/device.h>
#include <zephyr/drivers/can.h>

#define ID_SPEED 0x100 /* 2 bytes, big end first: 0.1 km/h */
#define ID_RPM   0x101 /* 2 bytes, big end first: turns per minute */
#define ID_TEMP  0x200 /* 1 byte: degrees Celsius */

static const struct device *const bus = DEVICE_DT_GET(DT_CHOSEN(zephyr_canbus));
