cmake_minimum_required(VERSION 3.1)
project (tos_c_sdk_test)

set(SDK_SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/..)
set(LOCAL_DEPS_ROOT ${SDK_SOURCE_DIR}/../third_party/pkgroot/usr)
set(LOCAL_DEPS_LIB ${LOCAL_DEPS_ROOT}/lib/x86_64-linux-gnu)
set(LOCAL_DEPS_INCLUDE ${LOCAL_DEPS_ROOT}/include)
set(LOCAL_DEPS_ARCH_INCLUDE ${LOCAL_DEPS_ROOT}/include/x86_64-linux-gnu)

include_directories(${SDK_SOURCE_DIR})

set(TEST_OBJECT_BASE_SOURCE_FILES src/tos_demo.c)


include_directories (${APR_INCLUDE_DIR})
include_directories (${APR_UTIL_INCLUDE_DIR})
include_directories ("${SDK_SOURCE_DIR}/tos_c_sdk/include")

find_library(APR_LIBRARY NAMES apr-1 apr
        HINTS ${LOCAL_DEPS_LIB} ${LOCAL_DEPS_ROOT}/lib
        NO_DEFAULT_PATH)
find_library(APR_UTIL_LIBRARY NAMES aprutil-1 aprutil
        HINTS ${LOCAL_DEPS_LIB} ${LOCAL_DEPS_ROOT}/lib
        NO_DEFAULT_PATH)
find_library(MINIXML_LIBRARY NAMES mxml
        HINTS ${LOCAL_DEPS_LIB} ${LOCAL_DEPS_ROOT}/lib
        NO_DEFAULT_PATH)
find_library(CURL_LIBRARY NAMES curl
        HINTS ${LOCAL_DEPS_LIB} ${LOCAL_DEPS_ROOT}/lib
        NO_DEFAULT_PATH)
find_library(CJSON_LIBRARY NAMES libcjson cjson
        HINTS ${LOCAL_DEPS_LIB} ${LOCAL_DEPS_ROOT}/lib
        NO_DEFAULT_PATH)

find_path(CURL_INCLUDE_DIR curl/curl.h
        HINTS ${LOCAL_DEPS_ARCH_INCLUDE} ${LOCAL_DEPS_INCLUDE}
        NO_DEFAULT_PATH)
find_path(CJSON_INCLUDE_DIR cjson/cJSON.h
        HINTS ${LOCAL_DEPS_INCLUDE}
        NO_DEFAULT_PATH)
find_path(MINIXML_INCLUDE_DIR mxml.h
        HINTS ${LOCAL_DEPS_INCLUDE}
        NO_DEFAULT_PATH)

if (CURL_INCLUDE_DIR)
    include_directories(${CURL_INCLUDE_DIR})
endif()
if (CJSON_INCLUDE_DIR)
    include_directories(${CJSON_INCLUDE_DIR})
endif()
if (MINIXML_INCLUDE_DIR)
    include_directories(${MINIXML_INCLUDE_DIR})
endif()

if (NOT APR_LIBRARY)
    message(FATAL_ERROR "Could not find APR library")
endif()
if (NOT APR_UTIL_LIBRARY)
    message(FATAL_ERROR "Could not find APR-Util library")
endif()
if (NOT MINIXML_LIBRARY)
    message(FATAL_ERROR "Could not find mxml library")
endif()
if (NOT CURL_LIBRARY)
    message(FATAL_ERROR "Could not find libcurl library")
endif()
if (NOT CJSON_LIBRARY)
    message(FATAL_ERROR "Could not find cJSON library")
endif()

find_package(Threads REQUIRED)

add_executable(object_base ${TEST_OBJECT_BASE_SOURCE_FILES})

set_target_properties(object_base PROPERTIES
        BUILD_RPATH "${LOCAL_DEPS_LIB};${CMAKE_BINARY_DIR}/build/${CMAKE_BUILD_TYPE}/lib"
)

target_link_libraries(object_base ve_tos_c_sdk ${APR_UTIL_LIBRARY} ${APR_LIBRARY} ${MINIXML_LIBRARY} ${CURL_LIBRARY} ${CJSON_LIBRARY} ${CMAKE_THREAD_LIBS_INIT})
