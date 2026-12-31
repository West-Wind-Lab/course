/*
 * The station's own screen: the temperature in big letters, and a chart of
 * the last ten values, drawn with LVGL.
 */

#include <lvgl.h>
#include <zephyr/device.h>
#include <zephyr/drivers/display.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

static const struct device *const screen = DEVICE_DT_GET(DT_CHOSEN(zephyr_display));
static lv_obj_t *label, *chart;
static lv_chart_series_t *line;

/* No sensor here: one tenth warmer every five seconds. Yours reads the sensor. */
static int temperature(void)
{
	return 215 + (int)(k_uptime_seconds() / 5) % 20;
}

static void draw(void)
{
	label = lv_label_create(lv_screen_active());
	lv_obj_set_style_text_font(label, &lv_font_montserrat_48, 0);
	lv_obj_align(label, LV_ALIGN_TOP_MID, 0, 20);

	chart = lv_chart_create(lv_screen_active());
	lv_obj_set_size(chart, 280, 120);
	lv_obj_align(chart, LV_ALIGN_BOTTOM_MID, 0, -20);
	lv_chart_set_axis_range(chart, LV_CHART_AXIS_PRIMARY_Y, 200, 250);
	line = lv_chart_add_series(chart, lv_palette_main(LV_PALETTE_BLUE),
				   LV_CHART_AXIS_PRIMARY_Y);
}

static void show(int t)
{
	lv_label_set_text_fmt(label, "%d.%d °C", t / 10, t % 10);
	lv_chart_set_next_value(chart, line, t);
}

int main(void)
{
	int64_t next = 0;

	if (!device_is_ready(screen)) {
		printk("no display\n");
		return 0;
	}

	draw();
	display_blanking_off(screen);

	while (1) {
		if (k_uptime_get() >= next) {
			next += 5000;
			show(temperature());
		}
		k_msleep(MIN(lv_timer_handler(), 100));
	}
}
