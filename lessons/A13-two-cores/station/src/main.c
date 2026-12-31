#include <zephyr/init.h>
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>
#include <zephyr/zbus/zbus.h>
#include <zephyr/zbus/proxy_agent/zbus_proxy_agent.h>
#include <zephyr/zbus/proxy_agent/zbus_proxy_agent_ipc.h>

#include "awake.h"
#include "wind.h"

LOG_MODULE_REGISTER(station, LOG_LEVEL_INF);

ZBUS_PROXY_AGENT_DEFINE(other_core, ZBUS_PROXY_AGENT_BACKEND_IPC,
			DT_NODELABEL(link));

/* ours: it also goes to the other core */
ZBUS_CHAN_DEFINE(interval_chan, struct interval, NULL, NULL,
		 ZBUS_OBSERVERS_EMPTY, ZBUS_MSG_INIT(0));
ZBUS_PROXY_ADD_CHAN(other_core, interval_chan);

/* the shadow of the sensor's channel */
ZBUS_SHADOW_CHAN_DEFINE(wind_chan, struct wind, other_core, NULL,
			ZBUS_OBSERVERS(on_wind), ZBUS_MSG_INIT(0));

static void show(const struct zbus_channel *chan)
{
	const struct wind *wind = zbus_chan_const_msg(chan);

	LOG_INF("wind %u: %u.%02u m/s", wind->number, wind->speed / 100,
		wind->speed % 100);
}
ZBUS_LISTENER_DEFINE(on_wind, show);

/* before the second core starts: nobody is awake yet */
static int start_clean(void)
{
	sys_write32(0, AWAKE);
	return 0;
}
SYS_INIT(start_clean, PRE_KERNEL_1, 0);

static int wait_for_the_other_core(void)
{
	while (IS_ENABLED(CONFIG_APP_WAIT) && sys_read32(AWAKE) == 0) {
		k_msleep(1);
	}
	return 0;
}
SYS_INIT(wait_for_the_other_core, APPLICATION, 0);

int main(void)
{
	struct interval interval = { .ms = 500 };

	zbus_chan_pub(&interval_chan, &interval, K_MSEC(100));
	k_msleep(2000);

	LOG_INF("busy for three seconds");
	k_sched_lock();
	k_busy_wait(3 * USEC_PER_SEC);
	k_sched_unlock();
	LOG_INF("done");
	k_msleep(1200);

	if (IS_ENABLED(CONFIG_APP_CRASH)) {
		k_panic();
	}
	return 0;
}
