# Makefiles/SAL.mk
# SAL Project
# Copyright (C) 2026 SAL Developer kljj04

$(SAL_OBJS): $(SDL3_ARCHIVE)

ifeq ($(strip $(SAL_SRCS)),)
$(SAL_TARGET):
	@printf '\033[38;2;255;120;120m[ERROR]$(RESET) No SAL C source files found under SAL\n' >&2
	@false
else ifeq ($(BUILD_TYPE),STATIC)
$(SAL_TARGET): $(SAL_OBJS) $(SDL3_ARCHIVE)
	@mkdir -p $(dir $@)
	$(call PrintTimed,$(COLOR_LINK)[ AR ],$@,rm -f $@ && $(AR) rcs $@ $(SAL_OBJS) && { TempDir="$$(mktemp -d)"; Target="$(abspath $@)"; cd "$$TempDir"; $(AR) x "$(abspath $(SDL3_ARCHIVE))"; for Object in *.o *.obj; do if [ -f "$$Object" ]; then $(AR) r "$$Target" "$$Object"; fi; done; rm -rf "$$TempDir"; })
else
$(SAL_TARGET): $(SAL_OBJS) $(SDL3_ARCHIVE)
	@mkdir -p $(dir $@)
	$(call PrintTimed,$(COLOR_LINK)[LINK],$@,$(CC) $(SAL_LDFLAGS) $(SAL_SHARED_LDFLAGS) $(SAL_OBJS) $(SDL3_LINK_LIBS) $(SAL_LDLIBS) -o $@)
endif

$(SDL3_ARCHIVE):
	@if [ ! -f $(SDL3_SOURCE)/CMakeLists.txt ]; then mkdir -p External; git clone --branch $(SDL3_VERSION) --depth 1 https://github.com/libsdl-org/SDL.git $(SDL3_SOURCE); fi
	@mkdir -p $(SDL3_BUILD_DIR)
	@python3 Scripts/SDLStage.py Configure '$(COLOR_CC)' '$(RESET)' $(SDL3_CMAKE) -S $(SDL3_SOURCE) -B $(SDL3_BUILD_DIR) -DCMAKE_INSTALL_PREFIX="$(abspath $(SDL3_INSTALL_DIR))" $(SDL3_CMAKE_FLAGS)
	@python3 Scripts/SDLStage.py Build '$(COLOR_CC)' '$(RESET)' $(SDL3_CMAKE) --build $(SDL3_BUILD_DIR) --parallel $(SDL3_BUILD_JOBS)
	@python3 Scripts/SDLStage.py Install '$(COLOR_CC)' '$(RESET)' $(SDL3_CMAKE) --install $(SDL3_BUILD_DIR)

$(SAL_OBJECT_DIR)/%.o: %.c
	@mkdir -p $(dir $@)
	$(call PrintTimed,$(COLOR_CC)[ CC ],$<,$(CC) $(SAL_CFLAGS) -c $< -o $@)

-include $(SAL_DEPS)
