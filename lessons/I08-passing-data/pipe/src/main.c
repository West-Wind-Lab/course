#include <zephyr/kernel.h>
#include <string.h>

K_PIPE_DEFINE(line, 32, 4);

/* Two lines in three pieces, 10 ms apart; then the same once more. */
static void writer(void *a, void *b, void *c)
{
	const char *const pieces[] = {"24.1", "0 C\n24.", "20 C\n"};

	for (int round = 0; round < 2; round++) {
		ARRAY_FOR_EACH(pieces, i) {
			k_sleep(K_TIMEOUT_ABS_MS(100 * round + 10 * i));
			k_pipe_write(&line, pieces[i], strlen(pieces[i]), K_FOREVER);
		}
	}
}

/* Collects bytes until the end of a line. */
static void collect(const uint8_t *bytes, int got)
{
	static char text[16];
	static size_t used;

	for (int i = 0; i < got; i++) {
		if (bytes[i] == '\n') { /* a whole line */
			text[used] = '\0';
			printk("  line: %s\n", text);
			used = 0;
		} else if (used < sizeof(text) - 1) {
			text[used++] = bytes[i];
		}
	}
}

static void take(k_timeout_t timeout)
{
	uint8_t bytes[16];
	int got = k_pipe_read(&line, bytes, sizeof(bytes), timeout);

	if (got > 0) {
		printk("%3u ms  %d bytes\n", k_uptime_get_32(), got);
		collect(bytes, got);
	}
}

static void reader(void *a, void *b, void *c)
{
	take(K_FOREVER); /* the first round */
	while (1) {
		take(K_MSEC(5)); /* the second */
	}
}

K_THREAD_DEFINE(t_writer, 1024, writer, NULL, NULL, NULL, 6, 0, 0);
K_THREAD_DEFINE(t_reader, 1024, reader, NULL, NULL, NULL, 5, 0, 0);
