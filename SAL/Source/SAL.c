// SAL/Source/SAL.c
// SAL Project
// Copyright (C) 2026 SAL Developer kljj04

#include <Types.h>
#include <SAL.h>
#include <SDL3/SDL.h>

SAL_API BOOLEAN SAL_Init(VOID)
{
    return SDL_Init(SAL_INIT_EVERYTHING);
}

SAL_API VOID SAL_Quit(VOID)
{
    SDL_Quit();
}

SAL_API PCCHAR8 SAL_GetError(VOID)
{
    return SDL_GetError();
}