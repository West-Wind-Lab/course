/* The wind sensor sends a line whenever it likes. The hardware puts the
 * bytes into our buffers, and calls us when there is something to read.
 */
#include <string.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/kernel.h>

static const struct device *const wind = DEVICE_DT_GET(DT_ALIAS(wind));

K_MSGQ_DEFINE(lines, 16, 8, 1);

static uint8_t buffers[2][16];
static int next = 1;

static void add(const uint8_t *data, size_t len)
{
	static char line[16];
	static size_t used;

	for (size_t i = 0; i < len; i++) {
		if (data[i] == '\n') {
			line[used] = '\0';
			k_msgq_put(&lines, line, K_NO_WAIT);
			used = 0;
		} else if (used < sizeof(line) - 1) {
			line[used++] = data[i];
		}
	}
}

static void as_it_comes(const uint8_t *data, size_t len)
{
	char piece[16] = {0};

	memcpy(piece, data, MIN(len, sizeof(piece) - 1));
	piece[strcspn(piece, "\n")] = '\0';
	k_msgq_put(&lines, piece, K_NO_WAIT);
}

static void on_event(const struct device *dev, struct uart_event *event, void *data)
{
	switch (event->type) {
	case UART_RX_RDY: {
		const uint8_t *bytes = event->data.rx.buf + event->data.rx.offset;

		if (IS_ENABLED(CONFIG_APP_WHOLE_LINES)) {
			add(bytes, event->data.rx.len);
		} else {
			as_it_comes(bytes, event->data.rx.len);
		}
		break;
	}
	case UART_RX_BUF_REQUEST:
		uart_rx_buf_rsp(dev, buffers[next], sizeof(buffers[next]));
		next = !next;
		break;
	default:
		break;
	}
}

int main(void)
{
	char line[16];

	uart_callback_set(wind, on_event, NULL);
	uart_rx_enable(wind, buffers[0], sizeof(buffers[0]), 2000);

	while (1) {
		k_msgq_get(&lines, line, K_FOREVER);
		printk("%4u ms: [%s]\n", k_uptime_get_32(), line);
	}
}
