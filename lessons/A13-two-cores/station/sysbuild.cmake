ExternalZephyrProject_Add(
  APPLICATION sensor
  SOURCE_DIR ${APP_DIR}/sensor
  BOARD esp32_devkitc/esp32/appcpu
)
sysbuild_add_dependencies(CONFIGURE ${DEFAULT_IMAGE} sensor)
sysbuild_add_dependencies(FLASH ${DEFAULT_IMAGE} sensor)
sysbuild_add_dependencies(FLASH sensor mcuboot)
