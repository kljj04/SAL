# Makefiles/Utils.mk
# SAL Project
# Copyright (C) 2026 SAL Developer kljj04

MonotonicMs = python3 -c "import time; print(time.monotonic_ns() // 1000000)"

IDE_MODE ?= 0

ifeq ($(IDE_MODE),1)

define PrintTimed
$(3)
endef

else

define PrintTimed
@Started=$$($(MonotonicMs)); Status=0; \
{ $(3); } || Status=$$?; \
Elapsed="$$(( $$($(MonotonicMs)) - Started ))ms"; \
if [ -t 2 ] && Size=$$(stty size <&2 2>/dev/null) && [ "$${Size##* }" -ge 80 ]; then \
    Name='$(2)'; Column=$$(( $${Size##* } - $${#Elapsed} - 3 )); \
    if [ "$$Column" -gt "$$(( $${#Name} + 8 ))" ]; then \
        printf '$(1)$(RESET) %s\033[%dG··· %s\n' "$$Name" "$$Column" "$$Elapsed" >&2; \
    else \
        printf '$(1)$(RESET) %s ··· %s\n' "$$Name" "$$Elapsed" >&2; \
    fi; \
else \
    printf '$(1)$(RESET) %s ··· %s\n' '$(2)' "$$Elapsed" >&2; \
fi; \
exit "$$Status"
endef

endif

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
