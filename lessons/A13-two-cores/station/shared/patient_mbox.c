/* A mailbox that tries again when the other core has not taken the last
 * signal yet. The ESP32's driver (Zephyr 4.5.0) returns -EBUSY at once, and
 * the link between the cores does not try again: a start could fail, when two
 * signals came close together.
 */
#define DT_DRV_COMPAT westwind_patient_mbox

#include <zephyr/drivers/mbox.h>
#include <zephyr/kernel.h>

#define BEHIND DEVICE_DT_GET(DT_INST_PHANDLE(0, behind))
#define TRIES  10000 /* about 10 ms */

static int patient_send(const struct device *dev, mbox_channel_id_t channel,
			const struct mbox_msg *msg)
{
	int err = -EBUSY;

	for (int i = 0; i < TRIES && err == -EBUSY; i++) {
		err = mbox_send(BEHIND, channel, msg);
		if (err == -EBUSY) {
			k_busy_wait(1);
		}
	}
	return err;
}

static int patient_register(const struct device *dev, mbox_channel_id_t channel,
			    mbox_callback_t cb, void *user_data)
{
	return mbox_register_callback(BEHIND, channel, cb, user_data);
}

static int patient_mtu(const struct device *dev)
{
	return mbox_mtu_get(BEHIND);
}

static uint32_t patient_channels(const struct device *dev)
{
	return 2;
}

static int patient_enable(const struct device *dev, mbox_channel_id_t channel, bool enable)
{
	return mbox_set_enabled(BEHIND, channel, enable);
}

static DEVICE_API(mbox, patient_api) = {
	.send = patient_send,
	.register_callback = patient_register,
	.mtu_get = patient_mtu,
	.max_channels_get = patient_channels,
	.set_enabled = patient_enable,
};

/* right after the mailbox behind it (MBOX_INIT_PRIORITY, 40) */
DEVICE_DT_INST_DEFINE(0, NULL, NULL, NULL, NULL, POST_KERNEL, 41, &patient_api);
