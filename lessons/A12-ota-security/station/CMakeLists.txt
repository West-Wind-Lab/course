cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(station)

target_sources(app PRIVATE src/main.c src/update.c)

# Our server's certificate, as a C array
generate_inc_file_for_target(app server.pem
  ${ZEPHYR_BINARY_DIR}/include/generated/server.pem.inc)
