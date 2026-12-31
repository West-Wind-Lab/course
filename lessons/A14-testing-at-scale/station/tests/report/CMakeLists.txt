# SPDX-License-Identifier: Apache-2.0
# REPORT_C picks the file under test (the video also runs the first try).
cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(report_test)
set(REPORT_C ${CMAKE_CURRENT_LIST_DIR}/../../src/report.c CACHE FILEPATH "file under test")
target_include_directories(app PRIVATE ../../src)
target_sources(app PRIVATE src/main.c ${REPORT_C})
