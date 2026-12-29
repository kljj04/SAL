// Tests/Source/Main.c
// SAL Project
// Copyright (C) 2026 SAL Developer kljj04

#include <Types.h>
#include <SAL/SAL.h>

INT32 main(VOID)
{
    SAL_WINDOW Window;

    if (!SAL_Init())
    {
        return 1;
    }

    if (!SAL_CreateWindow(&Window, "SAL Test", 1280, 720, SDL_WINDOW_RESIZABLE))
    {
        SAL_Quit();
        return 1;
    }

    while (!Window.ShouldClose)
    {
        SAL_PollEvents();

        SDL_SetRenderDrawColor(Window.Renderer, 30, 30, 40, 255);
        SDL_RenderClear(Window.Renderer);
        SDL_RenderPresent(Window.Renderer);
        SDL_Delay(16);
    }

    SAL_DestroyWindow(&Window);

    SAL_Quit();

    return 0;
}