# Project Yugen version information.
# LINEAGE_* aliases are retained for device-tree and kernel compatibility.

YUGEN_ANDROID_VERSION := 17
YUGEN_VERSION_MAJOR := 0
YUGEN_VERSION_MINOR := 1
YUGEN_BUILD_TYPE ?= UNOFFICIAL

ifeq ($(LINEAGE_VERSION_APPEND_TIME_OF_DAY),true)
    YUGEN_BUILD_DATE := $(shell date -u +%Y%m%d_%H%M%S)
else
    YUGEN_BUILD_DATE := $(shell date -u +%Y%m%d)
endif

YUGEN_VERSION := Yugen-v$(YUGEN_VERSION_MAJOR).$(YUGEN_VERSION_MINOR)-$(YUGEN_BUILD_DATE)-$(YUGEN_BUILD_TYPE)-$(TARGET_PRODUCT)
YUGEN_DISPLAY_VERSION := Yugen v$(YUGEN_VERSION_MAJOR).$(YUGEN_VERSION_MINOR) ($(YUGEN_BUILD_TYPE))

# Compatibility aliases consumed by Lineage-derived device trees and components.
LINEAGE_BUILD ?= $(TARGET_DEVICE)
LINEAGE_BUILDTYPE ?= $(YUGEN_BUILD_TYPE)
LINEAGE_VERSION := $(YUGEN_VERSION)
LINEAGE_DISPLAY_VERSION := $(YUGEN_DISPLAY_VERSION)

PRODUCT_PRODUCT_PROPERTIES += \
    ro.yugen.android.version=$(YUGEN_ANDROID_VERSION) \
    ro.yugen.build.type=$(YUGEN_BUILD_TYPE) \
    ro.yugen.build.date=$(YUGEN_BUILD_DATE) \
    ro.yugen.device=$(TARGET_PRODUCT) \
    ro.yugen.version=$(YUGEN_VERSION) \
    ro.yugen.display.version=$(YUGEN_DISPLAY_VERSION) \
    ro.custom.device=$(TARGET_PRODUCT) \
    ro.custom.version=$(YUGEN_VERSION) \
    ro.lineage.version=$(LINEAGE_VERSION) \
    ro.lineage.display.version=$(LINEAGE_DISPLAY_VERSION) \
    ro.lineage.build.version=$(YUGEN_VERSION_MAJOR).$(YUGEN_VERSION_MINOR) \
    ro.lineage.releasetype=$(LINEAGE_BUILDTYPE)
