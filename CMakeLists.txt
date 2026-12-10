cmake_minimum_required(VERSION 3.20)
project(VoxelGame CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(glfw3 REQUIRED)
find_package(OpenGL REQUIRED)
find_package(glm REQUIRED)

add_executable(VoxelGame
src/main.cpp
src/World.cpp
src/Player.cpp
src/Menu.cpp
src/Mods.cpp
src/Golem.cpp
)

target_link_libraries(VoxelGame PRIVATE glfw OpenGL::GL glm::glm)
target_include_directories(VoxelGame PRIVATE src)