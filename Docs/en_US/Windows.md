# Window management

[Documentation](README.md) · [한국어](../ko_KR/Windows.md)

## Creating and destroying windows

Pass a fresh caller-owned `SAL_WINDOW` to [SAL_CreateWindow](API/Include/Window/SAL_Window/SAL_CreateWindow.md). The title, dimensions and flags are passed to SDL3. Check the result before using the window or renderer.

Use [SAL_DestroyWindow](API/Include/Window/SAL_Window/SAL_DestroyWindow.md) to release both resources and reset the structure. Do not destroy the same SDL resources separately and then pass the stale structure to SAL.

## Structure members

| Member | Purpose |
| --- | --- |
| `Window` | SDL window handle |
| `Renderer` | SDL renderer handle |
| `UserData` | Application-defined pointer |
| `ShouldClose` | Application-managed close flag |

SAL does not automatically free memory referenced by `UserData` or set `ShouldClose` in response to events.

## Parent-associated windows

Use [SAL_CreateSubwindow](API/Include/Window/SAL_Window/SAL_CreateSubwindow.md) with an existing parent. Each successful call creates its own SDL window and renderer. The parent relationship is established using SDL; behavior can vary by backend.

Destroy child windows first. The caller must keep the associated structures valid and must not use stale handles after a parent is destroyed.

## Event handling

Use SDL events directly. In a multi-window application, inspect the relevant window ID and route window-specific events to the correct state. A native subwindow is not an in-window UI component.
