cmake_minimum_required(VERSION 3.20.0)
list(APPEND ZEPHYR_EXTRA_MODULES
     ${CMAKE_CURRENT_SOURCE_DIR}/../../I13-out-of-tree-driver/thermo)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(node)

target_sources(app PRIVATE src/main.c src/sensor.c src/interval.c)
target_sources_ifdef(CONFIG_MQTT_LIB app PRIVATE src/network.c src/uplink.c)
