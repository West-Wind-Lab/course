# SPDX-License-Identifier: Apache-2.0

cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(monitor)

target_sources(app PRIVATE src/main.c src/reader.c src/board.c)
# native_sim only: a warm afternoon on the emulated sensor, a finger on the
# emulated button
target_sources_ifdef(CONFIG_MONITOR_STAND_IN app PRIVATE src/stand_in.c src/finger_sim.c)
