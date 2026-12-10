project(RECEIVEMIDI VERSION 1.6.3)

set(SRC ${CMAKE_SOURCE_DIR}/ReceiveMIDI/Source)

juce_add_console_app(receivemidi
    PRODUCT_NAME "receivemidi")

juce_generate_juce_header(receivemidi)

target_sources(receivemidi
    PRIVATE
        ${SRC}/ApplicationCommand.cpp
        ${SRC}/ApplicationState.cpp
        ${SRC}/Main.cpp
        ${SRC}/MpeProfileNegotation.cpp
        ${SRC}/ScriptMidiMessageClass.cpp
        ${SRC}/ScriptOscClass.cpp
        ${SRC}/ScriptUtilClass.cpp
        ${SRC}/TerminalColor.cpp)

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
