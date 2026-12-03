TARGET := iphone:clang:12.4:8.0
ARCHS = arm64
INSTALL_TARGET_PROCESSES = XB06

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = XB06

XB06_FILES = Sources/main.m Sources/XB06AppDelegate.m
XB06_FRAMEWORKS = UIKit WebKit
XB06_COCOA_FLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/application.mk
