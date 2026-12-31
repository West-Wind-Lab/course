/* SPDX-License-Identifier: Apache-2.0 */
#define DT_DRV_COMPAT westwind_thermo

#include <zephyr/device.h>
#include <zephyr/drivers/emul.h>
#include <zephyr/drivers/i2c.h>
#include <zephyr/drivers/i2c_emul.h>
#include <zephyr/sys/byteorder.h>
#include <thermo/emul.h>

struct thermo_emul_data {
	uint8_t temp[2]; /* the chip's register 0 */
};

void thermo_emul_set(const struct emul *chip, int32_t milli)
{
	struct thermo_emul_data *data = chip->data;

	sys_put_be16(milli * 256 / 1000, data->temp);
}

static int thermo_emul_transfer(const struct emul *chip, struct i2c_msg *msgs,
				int num_msgs, int addr)
{
	struct thermo_emul_data *data = chip->data;

	/* the only thing this chip can do: write "0", then read two bytes */
	if (num_msgs != 2 || msgs[0].len != 1 || msgs[0].buf[0] != 0 ||
	    !(msgs[1].flags & I2C_MSG_READ) || msgs[1].len != 2) {
		return -EIO;
	}

	memcpy(msgs[1].buf, data->temp, 2);
	return 0;
}

static int thermo_emul_init(const struct emul *chip, const struct device *bus)
{
	thermo_emul_set(chip, 21500);
	return 0;
}

static const struct i2c_emul_api thermo_emul_api = {
	.transfer = thermo_emul_transfer,
};

#define THERMO_EMUL(i)							\
	static struct thermo_emul_data thermo_emul_data_##i;		\
	EMUL_DT_INST_DEFINE(i, thermo_emul_init, &thermo_emul_data_##i, NULL, \
			    &thermo_emul_api, NULL);

DT_INST_FOREACH_STATUS_OKAY(THERMO_EMUL)
