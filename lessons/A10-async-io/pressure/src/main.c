/* The air sensor pulls its pin when a value is ready. The driver reads it,
 * and the program finds it in its queue.
 */
#include <zephyr/drivers/sensor.h>
#include <zephyr/kernel.h>
#include <zephyr/rtio/rtio.h>

#define AIR DT_NODELABEL(air)

SENSOR_DT_STREAM_IODEV(air_stream, AIR, {SENSOR_TRIG_DATA_READY, SENSOR_STREAM_DATA_INCLUDE});
RTIO_DEFINE_WITH_MEMPOOL(queue, 4, 4, 8, 64, sizeof(void *));

static void show(uint8_t *buf)
{
	const struct sensor_decoder_api *decoder;
	struct sensor_q31_data air = {0};
	uint32_t frame = 0;

	sensor_get_decoder(DEVICE_DT_GET(AIR), &decoder);
	decoder->decode(buf, (struct sensor_chan_spec){SENSOR_CHAN_PRESS, 0}, &frame, 1, &air);

	/* q31, in kilopascal: rounded to hectopascal, as the weather report has it. */
	int64_t hpa = ((int64_t)air.readings[0].value * 10 + BIT64(30 - air.shift)) >> (31 - air.shift);

	printk("%4u ms: %d hPa\n", k_uptime_get_32(), (int)hpa);
}

int main(void)
{
	rtio_sqe_handle_t handle;

	sensor_stream(&air_stream, &queue, NULL, &handle);

	while (1) {
		struct rtio_cqe *done = rtio_cqe_consume_block(&queue);
		int err = done->result;
		uint8_t *buf = NULL;
		uint32_t len = 0;

		if (err == 0) {
			err = rtio_cqe_get_mempool_buffer(&queue, done, &buf, &len);
		}
		rtio_cqe_release(&queue, done);
		if (err != 0) {
			printk("no value: %d\n", err);
			continue;
		}
		show(buf);
		rtio_release_buffer(&queue, buf, len);
	}
}
