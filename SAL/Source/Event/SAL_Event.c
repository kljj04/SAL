// SAL/Source/Event/SAL_Event.c
// SAL Project
// Copyright (C) 2026 SAL Developer kljj04

#include <Event/SAL_Event.h>

SAL_INTERNAL SAL_WINDOW *SAL_GetWindowFromSDL(SDL_Window *Window)
{
    if (Window == NULL)
    {
        return NULL;
    }

    return SDL_GetPointerProperty(SDL_GetWindowProperties(Window), "SAL.Window", NULL);
}

SAL_INTERNAL VOID SAL_DispatchEvent(CONST SDL_Event *Event)
{
    if (Event->type == SDL_EVENT_QUIT)
    {
        INT32 Count;
        SDL_Window **Windows = SDL_GetWindows(&Count);

        if (Windows != NULL)
        {
            for (INT32 Index = 0; Index < Count; Index++)
            {
                SAL_WINDOW *Window = SAL_GetWindowFromSDL(Windows[Index]);

                if (Window != NULL)
                {
                    Window->ShouldClose = TRUE;
                }
            }

            SDL_free(Windows);
        }

        return;
    }

    SAL_WINDOW *Window = SAL_GetWindowFromSDL(SDL_GetWindowFromEvent(Event));

    if (Window == NULL)
    {
        return;
    }

    if (Event->type == SDL_EVENT_WINDOW_CLOSE_REQUESTED)
    {
        Window->ShouldClose = TRUE;
    }

    if (Window->EventCallback != NULL)
    {
        Window->EventCallback(Window, Event);
    }
}

/// [SAL_GetWindowByID]
/// Desc> Gets the SAL window associated with an SDL window ID
/// Param.ID> SDL window ID
/// Return> Pointer to the SAL window, or NULL if not found
SAL_API SAL_WINDOW *SAL_GetWindowByID(UINT32 ID)
{
    return SAL_GetWindowFromSDL(SDL_GetWindowFromID(ID));
}

/// [SAL_PollEvents]
/// Desc> Dispatches all pending SDL events without waiting
/// Param> None
/// Return> TRUE if at least one event was processed, FALSE otherwise
SAL_API BOOLEAN SAL_PollEvents(VOID)
{
    SDL_Event Event;
    BOOLEAN Processed = FALSE;

    while (SDL_PollEvent(&Event))
    {
        SAL_DispatchEvent(&Event);
        Processed = TRUE;
    }

    return Processed;
}

/// [SAL_WaitEvents]
/// Desc> Waits for an SDL event and dispatches pending events
/// Param> None
/// Return> TRUE if successful, FALSE otherwise
SAL_API BOOLEAN SAL_WaitEvents(VOID)
{
    SDL_Event Event;

    if (!SDL_WaitEvent(&Event))
    {
        return FALSE;
    }

    SAL_DispatchEvent(&Event);
    SAL_PollEvents();

    return TRUE;
}
