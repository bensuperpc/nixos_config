cmake_minimum_required(VERSION 3.21)

include($ENV{PICO_SDK_PATH}/external/pico_sdk_import.cmake)

project(app_target LANGUAGES C CXX ASM)

pico_sdk_init()

add_executable(app_target main.c)
target_link_libraries(app_target PRIVATE pico_stdlib)
pico_enable_stdio_usb(app_target 1)
pico_add_extra_outputs(app_target)
