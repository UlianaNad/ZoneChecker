
target_sources(${CMAKE_PROJECT_NAME} PUBLIC
    "main.cpp"
)

qt_add_library(Analyzer STATIC)
qt_add_qml_module(Analyzer
    URI Analyzer
    VERSION 1.0
    SOURCES
        threat_analyzer.cpp
        threat_analyzer.h
)

target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE
    Qt${QT_VERSION_MAJOR}::Core
    Qt${QT_VERSION_MAJOR}::Gui
    Qt${QT_VERSION_MAJOR}::Widgets
    Qt${QT_VERSION_MAJOR}::Quick
    Qt${QT_VERSION_MAJOR}::Qml)
