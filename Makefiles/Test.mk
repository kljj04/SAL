# Makefiles/Test.mk
# SAL Project
# Copyright (C) 2026 SAL Developer kljj04

ifeq ($(strip $(TEST_SRCS)),)
$(TEST_TARGET):
	@printf 'No test C source files found under Tests/Source\n' >&2
	@false
else
$(TEST_OBJS): | $(SDL3_ARCHIVE)

$(TEST_TARGET): $(TEST_OBJS) $(SAL_TARGET)
	@mkdir -p $(dir $@)
	$(call PrintTimed,$(COLOR_LINK)[LINK],$@,$(CC) $(TEST_LDFLAGS) $(TEST_OBJS) $(TEST_LIBRARY) $(TEST_SYSTEM_LIBS) -o $@)
endif

ifeq ($(PLATFORM),LINUX)
Run: All
	@$(TEST_TARGET)
else
Run:
	@printf 'Run is only supported for Linux on this host.\n' >&2
	@false
endif

-include $(TEST_DEPS)
