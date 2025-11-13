cmake_minimum_required(VERSION 3.14)
project(single_clock_dut)
find_package(verilator HINTS $ENV{VERILATOR_ROOT} ${VERILATOR_ROOT})
find_package(GTest REQUIRED)
include_directories(${GTEST_INCLUDE_DIRS})

if (NOT verilator_FOUND)
  message(FATAL_ERROR "Verilator was not found. Either install it, or set the VERILATOR_ROOT environment variable")
endif()

set(VERILATOR_SOURCES
  ${CMAKE_SOURCE_DIR}/rtl/top.sv
  # ${CMAKE_SOURCE_DIR}/rtl/simple_if.sv
  # ${CMAKE_SOURCE_DIR}/rtl/types_pkg.sv
)

add_executable(run_tests tb/cpp/test_top.cpp)

verilate(run_tests
  SOURCES ${VERILATOR_SOURCES}
  TOP_MODULE top
  PREFIX Vtop
  INCLUDE_DIRS "rtl"
)
target_link_libraries(run_tests PRIVATE ${GTEST_LIBRARIES})
