/* A web server with one page: /temperature. */

#include <string.h>
#include <zephyr/kernel.h>
#include <zephyr/net/http/server.h>
#include <zephyr/net/http/service.h>

#include "station.h"

static int answer(struct http_client_ctx *client, enum http_transaction_status status,
		  const struct http_request_ctx *request, struct http_response_ctx *response,
		  void *user_data)
{
	static char body[32];
	int value = temperature();

	if (status == HTTP_SERVER_REQUEST_DATA_FINAL) {
		snprintk(body, sizeof(body), "{\"temperature\": %d.%d}\n", value / 10, value % 10);
		response->body = body;
		response->body_len = strlen(body);
		response->final_chunk = true;
	}
	return 0;
}

static struct http_resource_detail_dynamic detail = {
	.common = {
		.type = HTTP_RESOURCE_TYPE_DYNAMIC,
		.bitmask_of_supported_http_methods = BIT(HTTP_GET),
		.content_type = "application/json",
	},
	.cb = answer,
};

static uint16_t port = 80;
HTTP_SERVICE_DEFINE(web, NULL, &port, 2, 2, NULL, NULL, NULL);
HTTP_RESOURCE_DEFINE(page, web, "/temperature", &detail);
