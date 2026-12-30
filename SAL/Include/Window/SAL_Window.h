// SAL/Include/Window/SAL_Window.h
// SAL Project
// Copyright (C) 2026 SAL Developer kljj04

#pragma once

#include <Types.h>
#include <SDL3/SDL.h>

typedef struct SAL_WINDOW SAL_WINDOW;
typedef VOID              (*SAL_EVENT_CALLBACK)(SAL_WINDOW *Window, CONST SDL_Event *Event);

struct SAL_WINDOW
{
    SDL_Window        *Window;
    SDL_Renderer      *Renderer;
    PVOID              UserData;
    BOOLEAN            ShouldClose;
    SAL_EVENT_CALLBACK EventCallback;
};

SAL_API BOOLEAN SAL_CreateWindow(SAL_WINDOW *Window, CSTRING Title, INT32 Width, INT32 Height, UINT64 Flags);
SAL_API BOOLEAN SAL_CreateSubwindow(SAL_WINDOW *Window, SAL_WINDOW *Parent, CSTRING Title, INT32 Width, INT32 Height, UINT64 Flags);
SAL_API BOOLEAN SAL_DestroyWindow(SAL_WINDOW *Window);
