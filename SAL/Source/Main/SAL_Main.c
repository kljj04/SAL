// SAL/Source/SAL_Main.c
// SAL Project
// Copyright (C) 2026 SAL Developer kljj04

#include <Types.h>
#include <Main/SAL_Main.h>
#include <SDL3/SDL.h>
#include <stdarg.h>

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

SAL_API VOID SAL_Log(PCCHAR8 Message, ...)
{
    VA_LIST Args;
    VA_START(Args, Message);
    SDL_LogMessageV(SDL_LOG_CATEGORY_APPLICATION, SDL_LOG_PRIORITY_INFO, Message, Args);
    VA_END(Args);
}

SAL_API BOOLEAN SAL_ClearError(VOID)
{
    return SDL_ClearError();
}

SAL_API BOOLEAN SAL_SetError(PCCHAR8 Message, ...)
{
    BOOLEAN Result;
    VA_LIST Args;

    VA_START(Args, Message);
    Result = SDL_SetErrorV(Message, Args);
    VA_END(Args);

    return Result;
}