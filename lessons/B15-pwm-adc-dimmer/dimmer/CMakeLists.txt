cmake_minimum_required(VERSION 3.20.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(dimmer)

target_sources(app PRIVATE src/main.c)
# native_sim only: the pretend LED logs what the fake PWM driver gets,
# and a stand-in turns the emulated knob.
target_sources_ifdef(CONFIG_PWM_FAKE app PRIVATE src/fake_led.c)
target_sources_ifdef(CONFIG_KNOB_STAND_IN app PRIVATE src/stand_in.c)
