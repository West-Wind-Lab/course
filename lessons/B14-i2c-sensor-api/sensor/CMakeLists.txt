cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(sensor)

target_sources(app PRIVATE src/main.c)
# native_sim only (it needs CONFIG_EMUL): the room the emulated chip measures
target_sources_ifdef(CONFIG_SENSOR_STAND_IN app PRIVATE src/stand_in.c)
