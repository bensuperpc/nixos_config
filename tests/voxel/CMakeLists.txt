cmake_minimum_required(VERSION 3.21)

project(app_target LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(raylib REQUIRED)
find_package(FastNoise2 REQUIRED)
find_package(ZLIB REQUIRED)
find_library(NBT_LIBRARY nbt++ REQUIRED)

add_executable(app_target main.cpp)
target_link_libraries(app_target PRIVATE raylib FastNoise2::FastNoise ${NBT_LIBRARY} ZLIB::ZLIB)
