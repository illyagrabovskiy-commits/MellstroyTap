THEOS ?= $(HOME)/theos
ARCHS = arm64
TARGET = iphone:clang:latest:15.0
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = BrawlTap
BrawlTap_FILES = Tweak.xm
BrawlTap_FRAMEWORKS = UIKit Foundation
BrawlTap_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
