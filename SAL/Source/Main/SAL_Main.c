// SAL/Source/SAL_Main.c
// SAL Project
// Copyright (C) 2026 SAL Developer kljj04

#include <Types.h>
#include <Main/SAL_Main.h>
#include <SDL3/SDL.h>

/// [SAL_Init]
/// Desc> Initializes SDL3 features
/// Param> None
/// Return> TRUE if successful, FALSE otherwise
SAL_API BOOLEAN SAL_Init(VOID)
{
    return SDL_Init(SAL_INIT_EVERYTHING);
}

/// [SAL_Quit]
/// Desc> Cleans up SDL3 features
/// Param> None
/// Return> None
SAL_API VOID SAL_Quit(VOID)
{
    SDL_Quit();
}

/// [SAL_GetError]
/// Desc> Gets the last error message for the current thread
/// Param> None
/// Return> The last error message, or an empty string if no error is set
SAL_API PCCHAR8 SAL_GetError(VOID)
{
    return SDL_GetError();
}