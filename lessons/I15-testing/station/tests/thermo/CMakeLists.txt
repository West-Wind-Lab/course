# SPDX-License-Identifier: Apache-2.0
# Tests the driver of lesson I13, with its emulated chip.
cmake_minimum_required(VERSION 3.20.0)
list(APPEND ZEPHYR_EXTRA_MODULES
     ${CMAKE_CURRENT_SOURCE_DIR}/../../../../I13-out-of-tree-driver/thermo)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(thermo_test)
target_sources(app PRIVATE src/main.c)
