/* SPDX-License-Identifier: Apache-2.0 */
#pragma once

#include <zephyr/drivers/emul.h>

/* Set the temperature the emulated chip measures, in thousandths of a degree */
void thermo_emul_set(const struct emul *chip, int32_t milli);

/* How long the chip was awake since the start, in milliseconds */
int64_t thermo_emul_awake(const struct emul *chip);
