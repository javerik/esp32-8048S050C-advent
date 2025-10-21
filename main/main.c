#include "freertos/FreeRTOS.h"
#include "driver/i2c_master.h"
#include "lvgl.h"
#include "ui.h"
#include "freertos/task.h"
#include "sunton_esp32_8048s050c.h"
#include "esp_log.h"
#include "demos/lv_demos.h"
void app_main(void)
{
    sunton_esp32s3_backlight_init();

    lv_display_t * disp = sunton_esp32s3_lcd_init();

    i2c_master_bus_handle_t i2c_master = sunton_esp32s3_i2c_master();
    lv_indev_t *indev = sunton_esp32s3_touch_init(i2c_master);
    //

    lv_obj_t * cursor = lv_label_create(lv_scr_act());
    lv_label_set_text(cursor, "+");
    lv_obj_set_style_text_color(cursor, lv_color_hex(0xFF0000), 0); // optional: red cross
    lv_indev_set_cursor(indev, cursor);


    lv_lock();
    ui_init();
    lv_unlock();
}