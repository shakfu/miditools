cmake_minimum_required(VERSION 3.22)

project(miditools LANGUAGES C CXX)

find_package(Git REQUIRED)

# SendMIDI and ReceiveMIDI vendor JUCE with local patches (SendMIDI/Patches/README.md).
# Patch a clean copy in the build tree so the JUCE submodule stays unmodified.
set(JUCE_SRC ${CMAKE_BINARY_DIR}/juce-src)
file(GLOB JUCE_PATCHES ${CMAKE_SOURCE_DIR}/SendMIDI/Patches/*.patch)
set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS ${JUCE_PATCHES})

execute_process(
    COMMAND ${GIT_EXECUTABLE} -C ${CMAKE_SOURCE_DIR}/JUCE rev-parse HEAD
    OUTPUT_VARIABLE juce_stamp
    OUTPUT_STRIP_TRAILING_WHITESPACE
    COMMAND_ERROR_IS_FATAL ANY)
foreach(patch ${JUCE_PATCHES})
    file(SHA256 ${patch} hash)
    string(APPEND juce_stamp " ${hash}")
endforeach()

set(old_stamp "")
if(EXISTS ${JUCE_SRC}.stamp)
    file(READ ${JUCE_SRC}.stamp old_stamp)
endif()

if(NOT old_stamp STREQUAL juce_stamp)
    message(STATUS "Extracting and patching JUCE into ${JUCE_SRC}")
    file(REMOVE_RECURSE ${JUCE_SRC} ${JUCE_SRC}.stamp)
    execute_process(
        COMMAND ${GIT_EXECUTABLE} -C ${CMAKE_SOURCE_DIR}/JUCE archive
            -o ${JUCE_SRC}.tar HEAD CMakeLists.txt modules extras/Build
        COMMAND_ERROR_IS_FATAL ANY)
    file(ARCHIVE_EXTRACT INPUT ${JUCE_SRC}.tar DESTINATION ${JUCE_SRC})
    file(REMOVE ${JUCE_SRC}.tar)
    foreach(patch ${JUCE_PATCHES})
        # Run from the JUCE repo: inside the superproject, git apply skips build/ silently.
        # Patches target JuceLibraryCode/modules; JUCE ships CRLF, the patches are LF.
        execute_process(
            COMMAND ${GIT_EXECUTABLE} -C ${CMAKE_SOURCE_DIR}/JUCE apply
                -p3 --unsafe-paths --directory=${JUCE_SRC}/modules
                --ignore-whitespace --whitespace=nowarn ${patch}
            COMMAND_ERROR_IS_FATAL ANY)
    endforeach()
    file(WRITE ${JUCE_SRC}.stamp "${juce_stamp}")
endif()

add_subdirectory(${JUCE_SRC} JUCE)
add_subdirectory(cmake/sendmidi SendMIDI)
add_subdirectory(cmake/receivemidi ReceiveMIDI)
