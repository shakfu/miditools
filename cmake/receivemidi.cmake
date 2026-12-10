cmake_minimum_required(VERSION 3.15)

project(RECEIVEMIDI VERSION 1.6.3)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})

juce_add_console_app(receivemidi
    PRODUCT_NAME "receivemidi")

juce_generate_juce_header(receivemidi)

target_sources(receivemidi
    PRIVATE
        Source/ApplicationCommand.cpp
        Source/ApplicationState.cpp
        Source/Main.cpp
        Source/MpeProfileNegotation.cpp
        Source/ScriptMidiMessageClass.cpp
        Source/ScriptOscClass.cpp
        Source/ScriptUtilClass.cpp
        Source/TerminalColor.cpp)

target_compile_definitions(receivemidi
    PRIVATE
        JUCE_WEB_BROWSER=0
        JUCE_USE_CURL=0
        JUCE_DISABLE_JUCE_VERSION_PRINTING=1)

target_link_libraries(receivemidi
    PRIVATE
        juce::juce_core
        juce::juce_events
        juce::juce_data_structures
        juce::juce_audio_basics
        juce::juce_audio_devices
        juce::juce_javascript
        juce::juce_midi_ci
        juce::juce_osc
    PUBLIC
        juce::juce_recommended_config_flags
        $<$<BOOL:${CMAKE_HOST_LINUX}>:atomic>
)
