# SPDX-License-Identifier: Apache-2.0

cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(button_debounce)

target_sources(app PRIVATE src/main.c)
# native_sim has no finger: a timer presses its emulated button.
if(CONFIG_BOARD_NATIVE_SIM)
  target_sources(app PRIVATE src/finger_sim.c)
endif()
