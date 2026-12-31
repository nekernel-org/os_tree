# // ============================================================= //
# // Ne.app NeANT OS Tree.
# // Copyright (C) 2026-2027, Amlal El Mahrouss and Ne.app, licensed under BSD-3 license.
# // ============================================================= //

cmake_minimum_required(VERSION 3.30)

project(TreeSrc VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

message(STATUS "=> Sources: ${CMAKE_SOURCE_DIR}/build/src;${CMAKE_SOURCE_DIR}/build/src/vendor")
message(STATUS "=> Include Dirs: ${CMAKE_SOURCE_DIR}/build/include;${CMAKE_SOURCE_DIR}/build/include/vendor")

message("NeAnt: Running submodule script...")
execute_process(COMMAND git submodule update --init)
message("NeAnt: Running submodule script... [ OK ]")

message("NeAnt: Running RSL build script...")

execute_process(COMMAND cd EXTERNAL_HEADERS/RSL && make -f treebuild.mk all)
message("NeAnt: Running RSL build script... [ OK ]")

# EOF
