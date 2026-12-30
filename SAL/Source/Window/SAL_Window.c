// SAL/Source/Window/SAL_Window.c
// SAL Project
// Copyright (C) 2026 SAL Developer kljj04

#include <Types.h>
#include <SDL3/SDL.h>
#include <Window/SAL_Window.h>
#include <Main/SAL_Main.h>

SAL_API BOOLEAN SAL_CreateWindow(SAL_WINDOW *Window, CSTRING Title, INT32 Width, INT32 Height, UINT64 Flags)
{
    if (Window == NULL)
    {
        return FALSE;
    }

    *Window = (SAL_WINDOW) {0};

    if (!SDL_CreateWindowAndRenderer(Title, Width, Height, Flags, &Window->Window, &Window->Renderer))
    {
        return FALSE;
    }

    if (!SDL_SetPointerProperty(SDL_GetWindowProperties(Window->Window), "SAL.Window", Window))
    {
        SAL_DestroyWindow(Window);
        return FALSE;
    }

    return TRUE;
}

SAL_API BOOLEAN SAL_CreateSubwindow(SAL_WINDOW *Window, SAL_WINDOW *Parent, CSTRING Title, INT32 Width, INT32 Height, UINT64 Flags)
{
    if (Window == NULL || Parent == NULL || Parent->Window == NULL || Window == Parent)
    {
        return FALSE;
    }

    if (!SAL_CreateWindow(Window, Title, Width, Height, Flags))
    {
        return FALSE;
    }

    if (!SDL_SetWindowParent(Window->Window, Parent->Window))
    {
        SAL_DestroyWindow(Window);

        return FALSE;
    }

    return TRUE;
}

SAL_API BOOLEAN SAL_DestroyWindow(SAL_WINDOW *Window)
{
    if (Window == NULL || Window->Window == NULL)
    {
        return SAL_SetError("Window is NULL");
    }

    if (Window->Renderer != NULL)
    {
        SDL_DestroyRenderer(Window->Renderer);
    }

    SDL_DestroyWindow(Window->Window);

    *Window = (SAL_WINDOW) {0};

    return TRUE;
}
