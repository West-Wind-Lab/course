#include <zephyr/init.h>
#include <zephyr/kernel.h>
#include <zephyr/logging/log.h>
#include <zephyr/zbus/zbus.h>
#include <zephyr/zbus/proxy_agent/zbus_proxy_agent.h>
#include <zephyr/zbus/proxy_agent/zbus_proxy_agent_ipc.h>

#include "awake.h"
#include "wind.h"

LOG_MODULE_REGISTER(sensor, LOG_LEVEL_INF);

ZBUS_PROXY_AGENT_DEFINE(other_core, ZBUS_PROXY_AGENT_BACKEND_IPC,
			DT_NODELABEL(link));

/* ours: it also goes to the other core */
ZBUS_CHAN_DEFINE(wind_chan, struct wind, NULL, NULL,
		 ZBUS_OBSERVERS_EMPTY, ZBUS_MSG_INIT(0));
ZBUS_PROXY_ADD_CHAN(other_core, wind_chan);

/* the shadow of the station's channel */
ZBUS_SHADOW_CHAN_DEFINE(interval_chan, struct interval, other_core, NULL,
			ZBUS_OBSERVERS(on_interval), ZBUS_MSG_INIT(0));

static K_SEM_DEFINE(started, 0, 1);
static atomic_t interval_ms;

static void set_interval(const struct zbus_channel *chan)
{
	const struct interval *interval = zbus_chan_const_msg(chan);

	LOG_INF("measuring every %u ms", interval->ms);
	atomic_set(&interval_ms, interval->ms);
	k_sem_give(&started);
}
ZBUS_LISTENER_DEFINE(on_interval, set_interval);

static int wait_for_the_other_core(void)
{
	sys_write32(1, AWAKE);
	k_msleep(CONFIG_APP_START_DELAY); /* the station gets ready */
	return 0;
}
SYS_INIT(wait_for_the_other_core, APPLICATION, 0);

int main(void)
{
	struct wind wind = { .number = 0 };

	k_sem_take(&started, K_FOREVER);

	while (1) {
		wind.number++;
		wind.speed = 320 + (wind.number * 37) % 110; /* no real sensor here */
		LOG_INF("measured %u", wind.number);
		zbus_chan_pub(&wind_chan, &wind, K_MSEC(100));
		k_msleep(atomic_get(&interval_ms));
	}
	return 0;
}
