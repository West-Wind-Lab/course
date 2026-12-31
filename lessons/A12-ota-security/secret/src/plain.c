/* The password as a setting (I16) */
#include <zephyr/settings/settings.h>

int save(const char *password, size_t size)
{
	return settings_save_one("station/password", password, size);
}

int load(char *password, size_t size)
{
	return settings_load_one("station/password", password, size) < 0 ? -1 : 0;
}
