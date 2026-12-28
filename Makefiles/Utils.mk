# Makefiles/Utils.mk
# SAL Project
# Copyright (C) 2026 SAL Developer kljj04

Clean:
	@printf '$(COLOR_CLEAN)[CLEAN]$(RESET) Build\n'
	@rm -rf Build

Format:
	@printf '$(COLOR_FORMAT)[FORMAT]$(RESET) SAL\n'
	@if [ -n "$(strip $(FORMAT_SRCS))" ]; then $(CLANG_FORMAT) -i $(FORMAT_SRCS); fi

BuildLinux:
	@$(MAKE) -f Makefiles/Makefile PLATFORM=LINUX All

BuildWin64:
	@$(MAKE) -f Makefiles/Makefile PLATFORM=WIN64 All

BuildAll: BuildLinux BuildWin64
