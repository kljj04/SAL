// SAL/Source/Window/SAL_Window.c
// SAL Project
// Copyright (C) 2026 SAL Developer kljj04

#include <Types.h>
#include <SDL3/SDL.h>
#include <Window/SAL_Window.h>

/// [SAL_CreateWindow]
/// Desc> Creates a window and renderer
/// Param.Window> Pointer to a SAL_WINDOW structure to be filled with window and renderer information
/// Param.Title> Title of the window
/// Param.Width> Width of the window
/// Param.Height> Height of the window
/// Param.Flags> SDL window flags (e.g., SDL_WINDOW_RESIZABLE)
/// Return> TRUE if successful, FALSE otherwise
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

/// [SAL_CreateSubwindow]
/// Desc> Creates a window and renderer associated with a parent window
/// Param.Window> Pointer to a SAL_WINDOW structure to be filled with window and renderer information
/// Param.Parent> Pointer to the parent SAL_WINDOW structure
/// Param.Title> Title of the subwindow
/// Param.Width> Width of the subwindow
/// Param.Height> Height of the subwindow
/// Param.Flags> SDL window flags (e.g., SDL_WINDOW_RESIZABLE)
/// Return> TRUE if successful, FALSE otherwise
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

/// [SAL_DestroyWindow]
/// Desc> Destroys a window and its renderer
/// Param.Window> Pointer to the SAL_WINDOW structure associated with the window
/// Return> TRUE if destruction was performed, FALSE if the window is invalid
/// Note> Resets the SAL_WINDOW structure after destruction
/// Warning> Destroy child windows before destroying their parent window
SAL_API BOOLEAN SAL_DestroyWindow(SAL_WINDOW *Window)
{
    if (Window == NULL || Window->Window == NULL)
    {
        return FALSE;
    }

    if (Window->Renderer != NULL)
    {
        SDL_DestroyRenderer(Window->Renderer);
    }

    SDL_DestroyWindow(Window->Window);

    *Window = (SAL_WINDOW) {0};

    return TRUE;
}
