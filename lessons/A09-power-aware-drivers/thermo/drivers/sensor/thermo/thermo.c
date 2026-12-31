/* SPDX-License-Identifier: Apache-2.0 */
#define DT_DRV_COMPAT westwind_thermo

#include <zephyr/device.h>
#include <zephyr/drivers/i2c.h>
#include <zephyr/drivers/sensor.h>
#include <zephyr/kernel.h>
#include <zephyr/pm/device.h>
#include <zephyr/pm/device_runtime.h>
#include <zephyr/sys/byteorder.h>

#define REG_TEMP   0x00 /* two bytes, 256 steps per degree */
#define REG_CONFIG 0x01 /* one byte: 1 is asleep, 0 is awake */

#define MEASURE_MS 100 /* a new value takes this long */

struct thermo_config {
	struct i2c_dt_spec bus;
};

struct thermo_data {
	int16_t raw;
};

static int thermo_pm_action(const struct device *dev, enum pm_device_action action)
{
	const struct thermo_config *config = dev->config;
	int err;

	switch (action) {
	case PM_DEVICE_ACTION_TURN_ON: /* the chip starts awake */
	case PM_DEVICE_ACTION_SUSPEND:
		return i2c_reg_write_byte_dt(&config->bus, REG_CONFIG, 1);
	case PM_DEVICE_ACTION_RESUME:
		err = i2c_reg_write_byte_dt(&config->bus, REG_CONFIG, 0);
		k_msleep(MEASURE_MS);
		return err;
	default:
		return -ENOTSUP;
	}
}

static int thermo_sample_fetch(const struct device *dev, enum sensor_channel chan)
{
	const struct thermo_config *config = dev->config;
	struct thermo_data *data = dev->data;
	uint8_t buf[2];
	int err;

	if (chan != SENSOR_CHAN_ALL && chan != SENSOR_CHAN_AMBIENT_TEMP) {
		return -ENOTSUP;
	}

	err = pm_device_runtime_get(dev);
	if (err < 0) {
		return err;
	}
	err = i2c_burst_read_dt(&config->bus, REG_TEMP, buf, sizeof(buf));
	pm_device_runtime_put(dev);

	if (err == 0) {
		data->raw = sys_get_be16(buf);
	}
	return err;
}

static int thermo_channel_get(const struct device *dev, enum sensor_channel chan,
			      struct sensor_value *val)
{
	const struct thermo_data *data = dev->data;

	if (chan != SENSOR_CHAN_AMBIENT_TEMP) {
		return -ENOTSUP;
	}

	return sensor_value_from_micro(val, data->raw * 1000000LL / 256);
}

static int thermo_init(const struct device *dev)
{
	const struct thermo_config *config = dev->config;

	if (!i2c_is_ready_dt(&config->bus)) {
		return -ENODEV;
	}

	return pm_device_driver_init(dev, thermo_pm_action);
}

static DEVICE_API(sensor, thermo_api) = {
	.sample_fetch = thermo_sample_fetch,
	.channel_get = thermo_channel_get,
};

#define THERMO_DEVICE(i)						\
	static struct thermo_data thermo_data_##i;			\
	static const struct thermo_config thermo_config_##i = {		\
		.bus = I2C_DT_SPEC_INST_GET(i),				\
	};								\
	PM_DEVICE_DT_INST_DEFINE(i, thermo_pm_action);			\
	SENSOR_DEVICE_DT_INST_DEFINE(i, thermo_init,			\
				     PM_DEVICE_DT_INST_GET(i),		\
				     &thermo_data_##i, &thermo_config_##i, \
				     POST_KERNEL, CONFIG_SENSOR_INIT_PRIORITY, \
				     &thermo_api);

DT_INST_FOREACH_STATUS_OKAY(THERMO_DEVICE)
