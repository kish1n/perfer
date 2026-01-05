cmake_minimum_required(VERSION 3.30)

set(CMAKE_EXPERIMENTAL_CXX_IMPORT_STD
  "d0edc3af-4c50-42ea-a356-e2862fe7a444")
set(CMAKE_CXX_MODULE_STD 1)
set(CMAKE_TOOLCHAIN_FILE $ENV{VCPKG_ROOT}/scripts/buildsystems/vcpkg.cmake CACHE FILEPATH "The cmake toolchain file")
set(CMAKE_CXX_STANDARD 23)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

project(perfer VERSION 0.1.0)

find_package(Qt6 COMPONENTS Core Gui Widgets Qml Quick REQUIRED)

qt_standard_project_setup(REQUIRES 6.8.2)

qt_add_executable(perfer)
target_sources(perfer
    PRIVATE
        src/main.cpp
    PRIVATE
    FILE_SET perfer_module
    TYPE CXX_MODULES
    FILES
)

qt_add_qml_module(perfer
    URI perfer_uri
    VERSION 0.1.0
    QML_FILES
        src/Main.qml
)

target_link_libraries(perfer
    PRIVATE
        Qt6::Core
        Qt6::Gui
)
