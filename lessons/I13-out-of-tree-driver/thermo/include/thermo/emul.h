/* SPDX-License-Identifier: Apache-2.0 */
#pragma once

#include <zephyr/drivers/emul.h>

/* Set the temperature the emulated chip measures, in thousandths of a degree */
void thermo_emul_set(const struct emul *chip, int32_t milli);
