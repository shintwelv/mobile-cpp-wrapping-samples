cmake_minimum_required(VERSION 3.10)
project(ImageProcessor)

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Include directories
include_directories(include)

# Source files
set(SOURCE_FILES
    src/image_processor.cpp
)

# Create a library
add_library(ImageProcessor SHARED ${SOURCE_FILES})

# Target properties for mobile platforms
set_target_properties(ImageProcessor PROPERTIES
    CLEAN_DIRECT_OUTPUT 1
)
