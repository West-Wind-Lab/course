# SPDX-License-Identifier: Apache-2.0

cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(race)

target_sources(app PRIVATE src/main.c)
# One add() for each choice in Kconfig.
target_sources_ifdef(CONFIG_RACE_NONE app PRIVATE src/add_plain.c)
target_sources_ifdef(CONFIG_RACE_MUTEX app PRIVATE src/add_mutex.c)
target_sources_ifdef(CONFIG_RACE_ATOMIC app PRIVATE src/add_atomic.c)
