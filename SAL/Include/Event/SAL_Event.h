// SAL/Include/Event/SAL_Event.h
// SAL Project
// Copyright (C) 2026 SAL Developer kljj04

#pragma once

#include <Types.h>
#include <SDL3/SDL.h>

#include <Window/SAL_Window.h>

SAL_API BOOLEAN SAL_PollEvents(VOID);
SAL_API BOOLEAN SAL_WaitEvents(VOID);
SAL_API SAL_WINDOW *SAL_GetWindowByID(UINT32 ID);
