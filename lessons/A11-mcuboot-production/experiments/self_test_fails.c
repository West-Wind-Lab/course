/* A new version with a bug: its test fails. */
#include <errno.h>

int self_test(void)
{
	return -EIO;
}
