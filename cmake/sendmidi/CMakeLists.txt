project(SENDMIDI VERSION 1.4.5)

set(SRC ${CMAKE_SOURCE_DIR}/SendMIDI/Source)

juce_add_console_app(sendmidi
    PRODUCT_NAME "sendmidi")

juce_generate_juce_header(sendmidi)

target_sources(sendmidi
    PRIVATE
        ${SRC}/ApplicationCommand.cpp
        ${SRC}/ApplicationState.cpp
        ${SRC}/Main.cpp
        ${SRC}/MpeProfileNegotation.cpp
        ${SRC}/MpeTestScenario.cpp
        ${SRC}/TerminalColor.cpp)

target_compile_definitions(sendmidi
    PRIVATE
        JUCE_WEB_BROWSER=0
        JUCE_USE_CURL=0
        JUCE_MODAL_LOOPS_PERMITTED=1
        JUCE_DISABLE_JUCE_VERSION_PRINTING=1)

target_link_libraries(sendmidi
    PRIVATE
        juce::juce_core
        juce::juce_events
        juce::juce_data_structures
        juce::juce_audio_basics
        juce::juce_audio_devices
        juce::juce_midi_ci
    PUBLIC
        juce::juce_recommended_config_flags
        $<$<BOOL:${CMAKE_HOST_LINUX}>:atomic>
)
