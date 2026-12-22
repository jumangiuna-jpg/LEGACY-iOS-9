ARCHS = armv7
TARGET = iphone:clang:9.3:9.0

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = LegacyHome

LegacyHome_FILES = app/main.m
LegacyHome_FRAMEWORKS = UIKit WebKit
LegacyHome_CFLAGS = -fobjc-arc
LegacyHome_INSTALL_PATH = /Applications
LegacyHome_BUNDLEID = com.legacy.ios9.home
LegacyHome_INFO_PLIST = app/Info.plist

include $(THEOS_MAKE_PATH)/application.mk
