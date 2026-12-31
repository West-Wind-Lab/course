# SPDX-License-Identifier: Apache-2.0
# The I22 node in miniature (video 19, I01): readings on a zbus channel, a
# listener and a subscriber, and a boot counter kept with the settings
# subsystem. Runs on native_sim; I22 builds the whole node.
cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(node)

target_sources(app PRIVATE src/main.c src/source.c src/logger.c src/uplink.c src/payload.c)
