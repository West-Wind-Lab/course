cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(car)

target_sources(app PRIVATE src/main.c)
target_sources_ifdef(CONFIG_APP_ENGINE app PRIVATE src/engine.c)
target_sources_ifdef(CONFIG_APP_DASHBOARD app PRIVATE src/dashboard.c)
