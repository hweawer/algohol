# Run PROGRAM with CASE.in on stdin and compare its output with CASE.out.
execute_process(COMMAND ${PROGRAM} INPUT_FILE ${CASE}.in OUTPUT_VARIABLE actual RESULT_VARIABLE status)
if(NOT status EQUAL 0)
    message(FATAL_ERROR "exited with: ${status}")
endif()

file(READ ${CASE}.out expected)
string(STRIP "${actual}" actual)
string(STRIP "${expected}" expected)
if(NOT actual STREQUAL expected)
    message(FATAL_ERROR "expected:\n${expected}\nactual:\n${actual}")
endif()
