/* The password in secure storage */
#include <psa/internal_trusted_storage.h>

#define PASSWORD 1

int save(const char *password, size_t size)
{
	return psa_its_set(PASSWORD, size, password, PSA_STORAGE_FLAG_NONE);
}

int load(char *password, size_t size)
{
	size_t length;

	return psa_its_get(PASSWORD, 0, size, password, &length);
}
