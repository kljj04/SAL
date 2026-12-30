// SAL/Include/Render/SAL_Render.h
// SAL Project
// Copyright (C) 2026 SAL Developer kljj04

#pragma once

#include <Types.h>
#include <Window/SAL_Window.h>

SAL_API BOOLEAN SAL_SetRenderColor(SAL_WINDOW *Window, UINT8 R, UINT8 G, UINT8 B, UINT8 A);
SAL_API BOOLEAN SAL_RenderClear(SAL_WINDOW *Window);
SAL_API BOOLEAN SAL_RenderPresent(SAL_WINDOW *Window);