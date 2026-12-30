# 창 관리

[문서 목차](README.md) · [English](../en_US/Windows.md)

## 창 생성과 해제

[SAL_CreateWindow](API/Include/Window/SAL_Window/SAL_CreateWindow.md)에 호출자가 관리하는 미사용 `SAL_WINDOW` 구조체를 전달합니다. 제목, 크기, 플래그는 SDL3에 전달됩니다. 성공 여부를 확인한 뒤 창과 렌더러를 사용합니다.

[SAL_DestroyWindow](API/Include/Window/SAL_Window/SAL_DestroyWindow.md)는 두 자원을 해제하고 구조체를 초기화합니다. SDL 자원을 직접 해제한 뒤 무효화된 구조체를 SAL에 다시 전달하지 않습니다.

## 구조체 멤버

| 멤버 | 용도 |
| --- | --- |
| `Window` | SDL 창 핸들 |
| `Renderer` | SDL 렌더러 핸들 |
| `UserData` | 응용 프로그램이 사용하는 포인터 |
| `ShouldClose` | 응용 프로그램이 관리하는 종료 플래그 |

SAL은 `UserData`가 가리키는 메모리를 자동으로 해제하거나 이벤트에 따라 `ShouldClose`를 자동 설정하지 않습니다.

## 부모 창과 하위 창

기존 부모 창을 [SAL_CreateSubwindow](API/Include/Window/SAL_Window/SAL_CreateSubwindow.md)에 전달합니다. 호출에 성공하면 별도의 SDL 창과 렌더러가 생성됩니다. 부모 관계는 SDL에서 설정하며 동작은 백엔드에 따라 달라질 수 있습니다.

하위 창을 먼저 해제합니다. 호출자는 관련 구조체의 수명을 관리하며 부모 창이 해제된 후 무효화된 핸들을 사용하지 않습니다.

## 이벤트 처리

SDL 이벤트를 직접 처리합니다. 여러 창을 사용하는 경우 관련 창 ID를 확인하여 각 창의 상태에 맞게 이벤트를 전달합니다. 네이티브 하위 창은 창 내부 UI 컴포넌트와 다릅니다.
