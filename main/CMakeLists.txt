
set(UI_SRCS
    ui/ui.c
    ui/ui_helpers.c
    ui/ui_events.c
    ui/screens/ui_Screen1.c
    ui/components/ui_comp_hook.c
    ui/components/ui_comp.c
)

idf_component_register(SRCS "main.c" "sunton_esp32_8048s050c.c" ${UI_SRCS}
                    INCLUDE_DIRS "." "ui/" "ui/screens"
                    REQUIRES lvgl esp_lcd esp_lcd_touch_gt911)