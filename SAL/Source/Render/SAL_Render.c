// SAL/Source/Render/SAL_Render.c
// SAL Project
// Copyright (C) 2026 SAL Developer kljj04

#include <Types.h>
#include <SDL3/SDL.h>
#include <Main/SAL_Main.h>
#include <Window/SAL_Window.h>
#include <Render/SAL_Render.h>

SAL_API BOOLEAN SAL_SetRenderColor(SAL_WINDOW *Window, UINT8 R, UINT8 G, UINT8 B, UINT8 A)
{
    if (Window == NULL || Window->Renderer == NULL)
    {
        return SAL_SetError("Invalid window renderer");
    }

    return SDL_SetRenderDrawColor(Window->Renderer, R, G, B, A);
}

SAL_API BOOLEAN SAL_RenderClear(SAL_WINDOW *Window)
{
    if (Window == NULL || Window->Renderer == NULL)
    {
        return SAL_SetError("Invalid window renderer");
    }

    return SDL_RenderClear(Window->Renderer);
}

SAL_API BOOLEAN SAL_RenderPresent(SAL_WINDOW *Window)
{
    if (Window == NULL || Window->Renderer == NULL)
    {
        return SAL_SetError("Invalid window renderer");
    }

    return SDL_RenderPresent(Window->Renderer);
}