/* SPDX-License-Identifier: Apache-2.0 */
/* A fake thermometer that can sleep, and needs time for a new value. */
#define DT_DRV_COMPAT westwind_thermo

#include <zephyr/device.h>
#include <zephyr/drivers/emul.h>
#include <zephyr/drivers/i2c.h>
#include <zephyr/drivers/i2c_emul.h>
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>
#include <zephyr/sys/byteorder.h>
#include <thermo/emul.h>

LOG_MODULE_REGISTER(chip, LOG_LEVEL_INF);

#define MEASURE_MS 100

struct thermo_emul_data {
	int32_t weather; /* the real temperature, in thousandths */
	uint8_t temp[2]; /* register 0: the last value it measured */
	bool asleep;
	int64_t woke;     /* when it woke up last */
	int64_t awake_ms; /* how long it was awake before that */
};

void thermo_emul_set(const struct emul *chip, int32_t milli)
{
	struct thermo_emul_data *data = chip->data;

	data->weather = milli;
}

int64_t thermo_emul_awake(const struct emul *chip)
{
	struct thermo_emul_data *data = chip->data;

	return data->awake_ms + (data->asleep ? 0 : k_uptime_get() - data->woke);
}

static void measure(struct thermo_emul_data *data)
{
	if (!data->asleep && k_uptime_get() - data->woke >= MEASURE_MS) {
		sys_put_be16(data->weather * 256 / 1000, data->temp);
	}
}

static void sleep_or_wake(struct thermo_emul_data *data, bool asleep)
{
	if (asleep == data->asleep) {
		return;
	}
	if (asleep) {
		measure(data);
		data->awake_ms += k_uptime_get() - data->woke;
	} else {
		data->woke = k_uptime_get();
	}
	data->asleep = asleep;
	LOG_INF("%s", asleep ? "asleep" : "awake");
}

static int thermo_emul_transfer(const struct emul *chip, struct i2c_msg *msgs,
				int num_msgs, int addr)
{
	struct thermo_emul_data *data = chip->data;

	/* write one byte to register 1: sleep or wake up */
	if (num_msgs == 1 && msgs[0].len == 2 && msgs[0].buf[0] == 1) {
		sleep_or_wake(data, msgs[0].buf[1] & 1);
		return 0;
	}
	/* read two bytes from register 0: the last value */
	if (num_msgs == 2 && msgs[0].len == 1 && msgs[0].buf[0] == 0 &&
	    (msgs[1].flags & I2C_MSG_READ) && msgs[1].len == 2) {
		measure(data);
		memcpy(msgs[1].buf, data->temp, 2);
		return 0;
	}
	return -EIO;
}

static int thermo_emul_init(const struct emul *chip, const struct device *bus)
{
	struct thermo_emul_data *data = chip->data;

	data->weather = 21500;
	sys_put_be16(data->weather * 256 / 1000, data->temp);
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
