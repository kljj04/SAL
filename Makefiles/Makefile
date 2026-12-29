# Makefiles/Makefile
# SAL Project
# Copyright (C) 2026 SAL Developer kljj04

include Makefiles/Configs.mk
include Makefiles/Utils.mk
include Makefiles/SAL.mk
include Makefiles/Test.mk

All: $(SAL_TARGET) $(TEST_TARGET)

Test: All
TestLinux: BuildLinux
TestWin64: BuildWin64
TestAll: BuildAll

.PHONY: All Clean Format BuildLinux BuildWin64 BuildAll Test Run TestAll TestLinux TestWin64
