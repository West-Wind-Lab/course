/* Fetch a new version from our server into the second slot. */
#include <zephyr/kernel.h>
#include <zephyr/mgmt/fota_http.h>
#include <zephyr/sys/printk.h>

/* Our server's certificate: the station believes no other server */
static const unsigned char server[] = {
#include "server.pem.inc"
	0x00,
};

/* In a product this comes from secure storage (../../secret) */
static const char *const password[] = {"Authorization: Bearer roof-1234\r\n", NULL};

static void progress(const struct fota_http_progress *now, void *user_data)
{
	static int shown = -1;
	int percent = now->total > 0 ? now->written * 100 / now->total : 0;

	if (shown < 0 || percent / 25 != shown / 25) {
		printk("%d%%\n", percent);
		shown = percent;
	}
}

int update(void)
{
	const struct fota_http_download_params file = {
		.url = CONFIG_APP_URL,
		.headers = password,
		.progress_cb = progress,
		.resume = true,
	};
	int err;

	fota_http_tls_add_ca(server, sizeof(server));

	err = fota_http_download(&file);
	if (err != 0) {
		return err;
	}

	return fota_http_apply(0, false);
}
