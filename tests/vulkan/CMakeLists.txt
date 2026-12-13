cmake_minimum_required(VERSION 3.21)

project(app_target LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Vulkan REQUIRED COMPONENTS glslc)
find_package(glfw3 REQUIRED)
find_package(SDL3 REQUIRED)
find_package(glm REQUIRED)

add_executable(app_target main.cpp)
target_link_libraries(app_target PRIVATE Vulkan::Vulkan glfw SDL3::SDL3 glm::glm)

set(SHADER ${CMAKE_CURRENT_BINARY_DIR}/shader.vert.spv)
add_custom_command(
    OUTPUT ${SHADER}
    COMMAND Vulkan::glslc ${CMAKE_CURRENT_SOURCE_DIR}/shader.vert -o ${SHADER}
    DEPENDS shader.vert
)
add_custom_target(shaders ALL DEPENDS ${SHADER})
