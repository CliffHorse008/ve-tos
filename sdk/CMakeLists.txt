cmake_minimum_required(VERSION 3.1)

PROJECT(ve_tos_c_sdk
        VERSION 2.1.0
        LANGUAGES C)
set(SDK_PROJECT_NAME ${PROJECT_NAME})


if(CMAKE_HOST_WIN32)

else()
    set(CMAKE_C_FLAGS " -g -ggdb -O0 -Wall -fpic -fPIC -D_LARGEFILE64_SOURCE")
    set(CMAKE_CXX_FLAGS " -g -ggdb -O0 -Wall -fpic -fPIC -D_LARGEFILE64_SOURCE")

    set(CMAKE_C_FLAGS_DEBUG " -g -ggdb -O0 -Wall -fpic -fPIC -D_LARGEFILE64_SOURCE")
    set(CMAKE_CXX_FLAGS_DEBUG " -g -ggdb -O0 -Wall -fpic -fPIC -D_LARGEFILE64_SOURCE")

    set(CMAKE_C_FLAGS_RELEASE " -O3 -Wall -fpic -fPIC -D_LARGEFILE64_SOURCE")
    set(CMAKE_CXX_FLAGS_RELEASE " -O3 -Wall -fpic -fPIC -D_LARGEFILE64_SOURCE")

    set(CMAKE_C_FLAGS_MINSIZEREF " -Os -Wall  -fpic -fPIC -D_LARGEFILE64_SOURCE")
    set(CMAKE_CXX_FLAGS_MINSIZEREF " -Os -Wall -fpic -fPIC -D_LARGEFILE64_SOURCE")

    set(CMAKE_C_FLAGS_RELWITHDEBINFO " -O2 -Wall -fpic -fPIC -D_LARGEFILE64_SOURCE")
    set(CMAKE_CXX_FLAGS_RELWITHDEBINFO " -O2 -Wall -fpic -fPIC -D_LARGEFILE64_SOURCE")

    set(CMAKE_C_FLAGS_COVERAGE " ${CMAKE_C_FLAGS_DEBUG} -fprofile-arcs -ftest-coverage")
    set(CMAKE_CXX_FLAGS_COVERAGE " ${CMAKE_C_FLAGS_DEBUG} -fprofile-arcs -ftest-coverage")
endif()


set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/build/${CMAKE_BUILD_TYPE}/lib)
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/build/${CMAKE_BUILD_TYPE}/lib)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/build/${CMAKE_BUILD_TYPE}/bin)
set(CMAKE_C_OUTPUT_EXTENSION_REPLACE 1)
set(CMAKE_CXX_OUTPUT_EXTENSION_REPLACE 1)

set(SDK_SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR})
set(LOCAL_DEPS_ROOT ${SDK_SOURCE_DIR}/../third_party/pkgroot/usr)
set(LOCAL_DEPS_LIB ${LOCAL_DEPS_ROOT}/lib/x86_64-linux-gnu)
set(LOCAL_DEPS_INCLUDE ${LOCAL_DEPS_ROOT}/include)
set(LOCAL_DEPS_ARCH_INCLUDE ${LOCAL_DEPS_ROOT}/include/x86_64-linux-gnu)

find_path(APR_INCLUDE_DIR apr_general.h
        HINTS ${LOCAL_DEPS_INCLUDE}
        PATH_SUFFIXES apr-1.0 apr-1
        NO_DEFAULT_PATH
)

if (NOT APR_INCLUDE_DIR)
    MESSAGE(FATAL_ERROR "Could not find APR headers in local dependency root: ${LOCAL_DEPS_ROOT}")
endif()

find_path(APR_UTIL_INCLUDE_DIR apr_md5.h
        HINTS ${LOCAL_DEPS_INCLUDE}
        PATH_SUFFIXES apr-1.0 apr-1
        NO_DEFAULT_PATH
)

if (NOT APR_UTIL_INCLUDE_DIR)
    MESSAGE(FATAL_ERROR "Could not find APR-Util headers in local dependency root: ${LOCAL_DEPS_ROOT}")
endif()


message(STATUS "APR_INCLUDE_DIR: ${APR_INCLUDE_DIR}")
message(STATUS "APR_UTIL_INCLUDE_DIR: ${APR_UTIL_INCLUDE_DIR}")

find_path(CURL_INCLUDE_DIR curl/curl.h
        HINTS ${LOCAL_DEPS_ARCH_INCLUDE} ${LOCAL_DEPS_INCLUDE}
        NO_DEFAULT_PATH
)
find_path(CJSON_INCLUDE_DIR cjson/cJSON.h
        HINTS ${LOCAL_DEPS_INCLUDE}
        NO_DEFAULT_PATH
)
find_path(MXML_INCLUDE_DIR mxml.h
        HINTS ${LOCAL_DEPS_INCLUDE}
        NO_DEFAULT_PATH
)

find_library(APR_LIBRARY NAMES apr-1 apr
        HINTS ${LOCAL_DEPS_LIB} ${LOCAL_DEPS_ROOT}/lib
        NO_DEFAULT_PATH
)
find_library(APR_UTIL_LIBRARY NAMES aprutil-1 aprutil
        HINTS ${LOCAL_DEPS_LIB} ${LOCAL_DEPS_ROOT}/lib
        NO_DEFAULT_PATH
)
find_library(CURL_LIBRARY NAMES curl
        HINTS ${LOCAL_DEPS_LIB} ${LOCAL_DEPS_ROOT}/lib
        NO_DEFAULT_PATH
)
find_library(CJSON_LIBRARY NAMES libcjson cjson
        HINTS ${LOCAL_DEPS_LIB} ${LOCAL_DEPS_ROOT}/lib
        NO_DEFAULT_PATH
)
find_library(MXML_LIBRARY NAMES mxml
        HINTS ${LOCAL_DEPS_LIB} ${LOCAL_DEPS_ROOT}/lib
        NO_DEFAULT_PATH
)


# options
option(BUILD_TEST_DEMO "Build test demo" OFF)

file(GLOB_RECURSE SRC_LIST "tos_c_sdk/*.c")

add_library(${SDK_PROJECT_NAME}_static STATIC ${SRC_LIST})
add_library(${SDK_PROJECT_NAME} SHARED ${SRC_LIST})

set_target_properties(${SDK_PROJECT_NAME} PROPERTIES
        BUILD_RPATH "${LOCAL_DEPS_LIB}"
        INSTALL_RPATH "${LOCAL_DEPS_LIB}"
)


include_directories(
        ${APR_INCLUDE_DIR}
        ${APR_UTIL_INCLUDE_DIR}
        ${CURL_INCLUDE_DIR}
        ${CJSON_INCLUDE_DIR}
        ${MXML_INCLUDE_DIR}
        "${SDK_SOURCE_DIR}/tos_c_sdk/include"
)

target_link_libraries(${SDK_PROJECT_NAME}
        ${APR_UTIL_LIBRARY}
        ${APR_LIBRARY}
        ${MXML_LIBRARY}
        ${CURL_LIBRARY}
        ${CJSON_LIBRARY}
)


INSTALL(TARGETS ${SDK_PROJECT_NAME}_static DESTINATION lib)
INSTALL(TARGETS ${SDK_PROJECT_NAME} DESTINATION lib)
INSTALL(DIRECTORY ${SDK_SOURCE_DIR}/tos_c_sdk/include/ DESTINATION include/ve_tos_c_sdk FILES_MATCHING PATTERN "*.h")

if (BUILD_TEST_DEMO)
    add_subdirectory(tos_c_sdk_test)
endif ()
