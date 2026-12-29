# Makefiles/Configs.mk
# SAL Project
# Copyright (C) 2026 SAL Developer kljj04

.DEFAULT_GOAL := All

MAKEFLAGS += --no-print-directory --silent

PLATFORM     ?= LINUX
BUILD_TYPE   ?= SHARED

CC           := clang
LD           := ld.lld
AR           := llvm-ar
CLANG_FORMAT := clang-format-21
PKG_CONFIG   := pkg-config

COMMA := ,

RWildcard     = $(foreach d,$(wildcard $(1:=/*)),$(call RWildcard,$d,$2) $(filter $(subst *,%,$2),$d))

DEPFLAGS     := -MMD -MP

SDL3_VERSION := release-3.4.2
SDL3_SOURCE  := External/SDL3
SDL3_BUILD_DIR := Build/External/SDL3/$(PLATFORM)
SDL3_INSTALL_DIR := $(SDL3_BUILD_DIR)/Install
SDL3_ARCHIVE := $(SDL3_INSTALL_DIR)/lib/libSDL3.a
SDL3_CMAKE   := cmake
SDL3_BUILD_JOBS ?= $(shell nproc)
SDL3_CMAKE_FLAGS := -DSDL_SHARED=OFF -DSDL_STATIC=ON -DSDL_TEST_LIBRARY=OFF -DSDL_TESTS=OFF -DSDL_EXAMPLES=OFF -DSDL_INSTALL=ON -DCMAKE_POSITION_INDEPENDENT_CODE=ON

WIN64_TARGET    ?= x86_64-w64-mingw32
WIN64_PKG_CONFIG_LIBDIR ?= /opt/cstar-windows/lib/pkgconfig

SAL_BINARY_DIR := Build/Binaries/$(PLATFORM)/$(BUILD_TYPE)
SAL_OBJECT_DIR := Build/Objects/$(PLATFORM)/$(BUILD_TYPE)

ifeq ($(PLATFORM),LINUX)
    ifeq ($(BUILD_TYPE),SHARED)
        SAL_TARGET := $(SAL_BINARY_DIR)/libsal.so
    else ifeq ($(BUILD_TYPE),STATIC)
        SAL_TARGET := $(SAL_BINARY_DIR)/libsal.a
    else
        $(error Unsupported Build Type: $(BUILD_TYPE))
    endif
else ifeq ($(PLATFORM),WIN64)
    ifeq ($(BUILD_TYPE),SHARED)
        SAL_TARGET := $(SAL_BINARY_DIR)/sal.dll
    else ifeq ($(BUILD_TYPE),STATIC)
        SAL_TARGET := $(SAL_BINARY_DIR)/libsal.a
    else
        $(error Unsupported Build Type: $(BUILD_TYPE))
    endif
else
    $(error Unsupported Platform: $(PLATFORM))
endif

ifeq ($(CC),clang)
    CC_MACRO := CC_CLANG
else ifeq ($(CC),gcc)
    CC_MACRO := CC_GCC
else
    $(error Unsupported Compiler: $(CC))
endif

SAL_LOCAL_SRCS := $(call RWildcard,SAL,*.c)
SAL_HEADERS    := $(call RWildcard,SAL,*.h)
SAL_SRCS       := $(SAL_LOCAL_SRCS)
SAL_OBJS       := $(patsubst %.c,$(SAL_OBJECT_DIR)/%.o,$(SAL_SRCS))
SAL_DEPS       := $(SAL_OBJS:.o=.d)

SAL_CFLAGS  := -std=gnu23 -Wall -Wextra -Wunused-variable -fcolor-diagnostics \
               $(DEPFLAGS) -ISAL/Include -ITests/Include -ICommon -I$(SDL3_SOURCE)/include \
               -DSAL_PLATFORM_$(PLATFORM) -DSAL_BUILD_$(BUILD_TYPE) -D$(CC_MACRO) -fvisibility=default

SAL_LDFLAGS := -fuse-ld=lld
SAL_LDLIBS  :=
SAL_SHARED_LDFLAGS := -shared

ifeq ($(PLATFORM),LINUX)
    SAL_CFLAGS  += -fPIC
    SDL3_LINK_LIBS := -Wl,--whole-archive $(SDL3_ARCHIVE) -Wl,--no-whole-archive -pthread -ldl -lm
    SAL_SHARED_LDFLAGS += -Wl,-soname,libsal.so
else ifeq ($(PLATFORM),WIN64)
    SAL_CFLAGS  += --target=$(WIN64_TARGET)
    SAL_LDFLAGS += --target=$(WIN64_TARGET)
    SDL3_CMAKE_FLAGS += -DCMAKE_SYSTEM_NAME=Windows -DCMAKE_C_COMPILER=$(WIN64_TARGET)-gcc -DCMAKE_CXX_COMPILER=$(WIN64_TARGET)-g++ -DCMAKE_RC_COMPILER=$(WIN64_TARGET)-windres -DSDL_AUDIO=ON -DSDL_VIDEO=ON
    SDL3_ARCHIVE := $(SDL3_INSTALL_DIR)/lib/libSDL3.a
    SDL3_LINK_LIBS := -Wl,--whole-archive $(SDL3_ARCHIVE) -Wl,--no-whole-archive -lmingw32 -lwinmm -limm32 -lole32 -loleaut32 -lversion -luuid -lsetupapi -lhid -luser32 -lgdi32 -lshell32 -ladvapi32
    SAL_SHARED_LDFLAGS += -Wl,--out-implib,$(SAL_BINARY_DIR)/libsal.dll.a
endif

TEST_SYSTEM_LIBS := $(filter-out -Wl$(COMMA)--whole-archive -Wl$(COMMA)--no-whole-archive $(SDL3_ARCHIVE),$(SDL3_LINK_LIBS))

ifeq ($(BUILD_TYPE),STATIC)
    SDL3_LINK_LIBS :=
endif

TEST_SRCS := $(call RWildcard,Tests,*.c)
TEST_OBJS := $(patsubst %.c,$(SAL_OBJECT_DIR)/%.o,$(TEST_SRCS))
TEST_DEPS := $(TEST_OBJS:.o=.d)
TEST_CFLAGS := $(SAL_CFLAGS)
TEST_LDFLAGS := $(SAL_LDFLAGS)
TEST_LIBRARY := $(SAL_TARGET)
TEST_TARGET := $(SAL_BINARY_DIR)/SALTest

ifeq ($(PLATFORM),WIN64)
    TEST_TARGET := $(SAL_BINARY_DIR)/SALTest.exe
    ifeq ($(BUILD_TYPE),SHARED)
        TEST_LIBRARY := $(SAL_BINARY_DIR)/libsal.dll.a
    endif
else ifeq ($(BUILD_TYPE),SHARED)
    TEST_LDFLAGS += -Wl,-rpath,'$$ORIGIN'
endif

FORMAT_EXCLUDE_SRCS :=
FORMAT_ALL_SRCS     := $(call RWildcard,Common,*.h) $(SAL_LOCAL_SRCS) $(SAL_HEADERS) $(TEST_SRCS) $(call RWildcard,Tests/Include,*.h)
FORMAT_SRCS         := $(filter-out $(FORMAT_EXCLUDE_SRCS),$(FORMAT_ALL_SRCS))

ESC          := $(shell printf '\033')
RESET        := $(ESC)[0m

COLOR_CC     := $(ESC)[38;2;100;180;255m
COLOR_LINK   := $(ESC)[38;2;120;220;120m
COLOR_CLEAN  := $(ESC)[38;2;255;120;120m
COLOR_FORMAT := $(ESC)[38;2;255;190;100m
