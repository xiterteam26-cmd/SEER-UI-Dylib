ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:14.0
INSTALL_TARGET_PROCESSES = YourOwnApp

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = SEERUIDemo
SEERUIDemo_FILES = Tweak.xm
SEERUIDemo_CFLAGS = -fobjc-arc
SEERUIDemo_FRAMEWORKS = UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
