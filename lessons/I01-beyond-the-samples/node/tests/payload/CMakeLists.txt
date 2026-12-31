# SPDX-License-Identifier: Apache-2.0
# Ztest for payload(): native_sim runs it on your computer. PAYLOAD_C picks
# the file under test (the video also runs the first, naive try).
cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(payload_test)

set(PAYLOAD_C ${CMAKE_CURRENT_LIST_DIR}/../../src/payload.c CACHE FILEPATH "payload() under test")
target_include_directories(app PRIVATE ../../src)
target_sources(app PRIVATE src/main.c ${PAYLOAD_C})
