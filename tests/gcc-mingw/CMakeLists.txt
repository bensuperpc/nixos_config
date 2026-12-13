cmake_minimum_required(VERSION 3.21)

project(app_target LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

enable_testing()

add_executable(app_target main.cpp)

# Runs through Wine (CMAKE_CROSSCOMPILING_EMULATOR)
add_test(NAME run COMMAND app_target)
