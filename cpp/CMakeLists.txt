cmake_minimum_required(VERSION 3.20)
project(algohol CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    # Keeps asserts and debug symbols.
    set(CMAKE_BUILD_TYPE Debug)
endif()

add_executable(binary_search divide_and_conqurer/binary_search.cpp)
add_executable(count_sort divide_and_conqurer/count_sort.cpp)
add_executable(merge_sort divide_and_conqurer/merge_sort.cpp)
add_executable(knapsack dynamic_programming/knapsack.cpp)
add_executable(levenstain_distance dynamic_programming/levenstein_distance.cpp)
add_executable(lds dynamic_programming/longest_divisible_subsequence.cpp)
add_executable(continuous_knapsack greedy/continuous_knapsack.cpp)
add_executable(different_terms greedy/different_terms.cpp)
add_executable(huffman_decoding greedy/huffman_decoding.cpp)
add_executable(huffman_encoding greedy/huffman_encoding.cpp)
add_executable(point_coverage greedy/point_coverage.cpp)
add_executable(priority_queue greedy/priority_queue.cpp)
add_executable(fib trival/fib.cpp)
add_executable(fib_last_digit trival/fib_last_digit.cpp)
add_executable(gcd trival/gcd.cpp)
add_executable(brackets_balancing simple_ds/brackets_balancing.cpp)
add_executable(tree_height simple_ds/tree_height.cpp)
add_executable(max_stack simple_ds/max_stack.cpp)
add_executable(max_in_sliding_window simple_ds/max_in_sliding_window.cpp)
add_executable(network_packages simple_ds/network_packages.cpp)
add_executable(heap_build priority_queues_disjoined_sets/heap_build.cpp)
add_executable(parallel_execution priority_queues_disjoined_sets/parallel_execution.cpp)
add_executable(tables_join priority_queues_disjoined_sets/tables_join.cpp)
add_executable(priority_queues_disjoined_sets priority_queues_disjoined_sets/auto_program_analysis.cpp)
add_executable(open_addressed_table hash_based_algorithms/open_addressed_table.cpp)
add_executable(list_hash_map hash_based_algorithms/list_hash_map.cpp)
add_executable(rabin_karp hash_based_algorithms/rabin_karp.cpp)
add_executable(tree_traversals trees/tree_traversals.cpp)
add_executable(binary_tree_property trees/binary_tree_property.cpp)
add_executable(binary_tree_general_property trees/binary_tree_general_property.cpp)
add_executable(set_with_distance_queries trees/set_with_distance_queries.cpp)

enable_testing()

# Programs that read stdin: io_tests/<target>/<case>.in is compared with <case>.out.
file(GLOB io_inputs CONFIGURE_DEPENDS RELATIVE ${CMAKE_CURRENT_SOURCE_DIR}/io_tests io_tests/*/*.in)
foreach(input ${io_inputs})
    get_filename_component(target ${input} DIRECTORY)
    get_filename_component(case ${input} NAME_WE)
    add_test(NAME ${target}.${case}
             COMMAND ${CMAKE_COMMAND}
                     -DPROGRAM=$<TARGET_FILE:${target}>
                     -DCASE=${CMAKE_CURRENT_SOURCE_DIR}/io_tests/${target}/${case}
                     -P ${CMAKE_CURRENT_SOURCE_DIR}/io_tests/run.cmake)
endforeach()

include(FetchContent)
set(INSTALL_GTEST OFF)
set(BUILD_GMOCK OFF)
FetchContent_Declare(googletest
    URL https://github.com/google/googletest/archive/refs/tags/v1.18.0.tar.gz)
FetchContent_MakeAvailable(googletest)
include(GoogleTest)

# One executable per problem, so that every problem can define its own Solution.
file(GLOB unit_tests CONFIGURE_DEPENDS leetcode/*/*_test.cpp)
foreach(source ${unit_tests})
    get_filename_component(directory ${source} DIRECTORY)
    get_filename_component(name ${directory} NAME)
    add_executable(${name} ${source})
    target_link_libraries(${name} PRIVATE GTest::gtest_main)
    gtest_discover_tests(${name} TEST_PREFIX ${name}.)
endforeach()
