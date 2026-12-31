cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(station)

target_sources(app PRIVATE src/main.c src/publish.c src/web.c)

# The web server finds its pages in a section of its own
zephyr_linker_sources(SECTIONS sections-rom.ld)
