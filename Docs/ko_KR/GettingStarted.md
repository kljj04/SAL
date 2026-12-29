# 시작하기

[문서 목차](README.md) · [English](../en_US/GettingStarted.md)

## 초기화

창을 생성하기 전에 `SAL_Init()`을 호출합니다. 이 함수는 `SAL_INIT_EVERYTHING`에 지정된 SDL3 서브시스템을 초기화합니다.

## 첫 번째 창

다음 예제는 크기를 변경할 수 있는 창을 생성하고, SDL 이벤트를 처리하며, 배경을 렌더링한 뒤 자원을 해제합니다.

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

프로젝트에 포함된 테스트 프로그램도 같은 기본 수명 주기를 보여 줍니다. [빌드 안내](Build.md)를 참고하여 실행할 수 있습니다.

## 다음 단계

자원 소유권은 [설계](Architecture.md), 각 함수의 세부 사항은 [API 참조](../API/README.md)를 참고합니다.
