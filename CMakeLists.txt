cmake_minimum_required(VERSION 3.16)
project(lr2_mini_calc LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_library(calc STATIC
    src/calculator.cpp
)

target_include_directories(calc PUBLIC
    ${CMAKE_CURRENT_SOURCE_DIR}/include
)

add_executable(calc_app
    src/main.cpp
)

target_link_libraries(calc_app PRIVATE calc)
