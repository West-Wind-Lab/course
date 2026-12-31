# SPDX-License-Identifier: Apache-2.0
cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(talk)

target_sources(app PRIVATE src/main.c)
# How lines are received: one of the two files, chosen in Kconfig
target_sources_ifdef(CONFIG_TALK_RX_POLLED app PRIVATE src/line_polled.c)
target_sources_ifdef(CONFIG_TALK_RX_IRQ app PRIVATE src/line_irq.c)
