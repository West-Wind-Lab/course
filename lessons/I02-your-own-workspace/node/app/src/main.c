#include <zephyr/kernel.h>
#include <node/payload.h>

int main(void)
{
	char text[16];

	payload(text, sizeof(text), 24250);
	printk("node app on %s: %s C\n", CONFIG_BOARD_TARGET, text);
	return 0;
}
