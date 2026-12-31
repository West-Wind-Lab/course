cmake_minimum_required(VERSION 3.20.0)
list(APPEND DTS_ROOT ${CMAKE_CURRENT_LIST_DIR}/..)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(sensor)

target_include_directories(app PRIVATE ../shared)
target_sources(app PRIVATE src/main.c ../shared/patient_mbox.c)
zephyr_linker_sources(SECTIONS SORT_KEY zz last.ld)
