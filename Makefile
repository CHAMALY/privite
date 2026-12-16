# Makefile

export THEOS ?= /var/jb/var/mobile/theos
export CC = ccache gcc
export CXX = ccache g++
ARCHS = arm64

DEBUG = 0
FINALPACKAGE = 1
FOR_RELEASE = 1
THEOS_PACKAGE_SCHEME = rootless
THEOS_LEAN_AND_MEAN = 1
THEOS_NO_DEFAULTS = 1
TARGET = iphone:clang:latest:13.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = RIOSSM

$(TWEAK_NAME)_INSTALL_TARGET_PROCESSES = UnityFramework


RIOSSM_LDFLAGS += Other/libdobby_fixed.a

ZEXIS_PATH = $(shell pwd)/Zexishook

$(TWEAK_NAME)_CCFLAGS = -std=c++17 -fno-rtti -DNDEBUG -Wall -Wno-deprecated-declarations -Wno-unused-variable -Wno-unused-value -Wno-unused-function -fvisibility=hidden
$(TWEAK_NAME)_CCFLAGS += -x objective-c++

$(TWEAK_NAME)_LDFLAGS += JRMemory.framework/JRMemory



$(TWEAK_NAME)_LDFLAGS    += -L$(THEOS_PROJECT_DIR)/API -lKyojinxSDK







$(TWEAK_NAME)_LDFLAGS += -w -undefined dynamic_lookup

$(TWEAK_NAME)_LDFLAGS += -L$(ZEXIS_PATH) -lzexis

$(TWEAK_NAME)_CFLAGS = -fobjc-arc -I$(ZEXIS_PATH) -Wall -Wno-deprecated-declarations -Wno-unused-variable -Wno-unused-value -Wno-unused-function -fvisibility=hidden -w

$(TWEAK_NAME)_FRAMEWORKS = UIKit Foundation Security QuartzCore CoreGraphics CoreText AVFoundation Accelerate GLKit SystemConfiguration GameController

$(TWEAK_NAME)_FILES = ImGuiDrawView.mm \
    $(wildcard LoadView/*.mm) \
    $(wildcard LoadView/*.m) \
    $(wildcard IMGUI/*.cpp) \
    $(wildcard IMGUI/*.mm) \
    $(wildcard Antiban.mm) \
    $(wildcard fishhook.c) \
    $(wildcard oxorany/*.cpp) \
    $(wildcard Hosts/*.m) \
    $(wildcard Helper/*.cpp) \
    $(wildcard Helper/*.mm)
    

include $(THEOS_MAKE_PATH)/tweak.mk