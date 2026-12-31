/* The engine: three messages, twice a second. */
#include <zephyr/kernel.h>
#include <zephyr/sys/byteorder.h>
#include <zephyr/sys/printk.h>
#include "car.h"

static void send(uint32_t id, const uint8_t *data, uint8_t len)
{
	struct can_frame frame = {.id = id, .dlc = len};

	memcpy(frame.data, data, len);

	int err = can_send(bus, &frame, K_MSEC(100), NULL, NULL);

	if (err) {
		printk("engine: %03x not sent (%d)\n", id, err);
	}
}

static void engine(void *a, void *b, void *c)
{
	uint16_t speed = 500; /* 50.0 km/h */
	uint8_t data[2];
	uint8_t temp = 90;

	for (int i = 0; CONFIG_APP_ROUNDS == 0 || i < CONFIG_APP_ROUNDS; i++) {
		sys_put_be16(speed, data);
		send(ID_SPEED, data, 2);

		sys_put_be16(speed * 4, data);
		send(ID_RPM, data, 2);

		send(ID_TEMP, &temp, 1);
		speed = speed < 1200 ? speed + 5 : 500;
		k_msleep(500);
	}
	printk("engine: off\n");
}

K_THREAD_DEFINE(engine_id, 2048, engine, NULL, NULL, NULL, 5, 0, 500);
