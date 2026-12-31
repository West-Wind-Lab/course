/* Keep the station's password in the flash, and read it back. */
#include <zephyr/kernel.h>
#include <zephyr/settings/settings.h>
#include <zephyr/sys/printk.h>

int save(const char *password, size_t size);
int load(char *password, size_t size);

int main(void)
{
	static const char password[] = "roof-1234";
	char back[16] = "";

	settings_subsys_init();
	if (save(password, sizeof(password)) != 0 || load(back, sizeof(back)) != 0) {
		printk("could not keep the password\n");
		return 0;
	}
	printk("the password is %s\n", back);

	return 0;
}
