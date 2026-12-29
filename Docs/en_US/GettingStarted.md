# Getting started

[Documentation](README.md) · [한국어](../ko_KR/GettingStarted.md)

## Initialization

Call `SAL_Init()` before creating windows. It initializes the SDL3 subsystems selected by `SAL_INIT_EVERYTHING`.

## First window

The following example creates a resizable window, processes SDL events, renders a background and releases its resources.

```c
#include <Types.h>
#include <SAL.h>
#include <Window/SAL_Window.h>

INT32 main(VOID)
{
    SAL_WINDOW Window;
    SDL_Event  Event;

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
        while (SDL_PollEvent(&Event))
        {
            if (Event.type == SDL_EVENT_QUIT)
            {
                Window.ShouldClose = TRUE;
            }
        }

        SDL_SetRenderDrawColor(Window.Renderer, 30, 30, 40, 255);
        SDL_RenderClear(Window.Renderer);
        SDL_RenderPresent(Window.Renderer);
        SDL_Delay(16);
    }

    SAL_DestroyWindow(&Window);
    SAL_Quit();

    return 0;
}
```

The bundled test application demonstrates the same basic lifecycle. Build and run it using the [build guide](Build.md).

## Next steps

See [Architecture](Architecture.md) for ownership rules and the [API reference](../API/README.md) for function details.
