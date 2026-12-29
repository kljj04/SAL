# Architecture

[Documentation](README.md) · [한국어](../ko_KR/Architecture.md)

## SDL integration

SAL builds on SDL3 rather than replacing its platform backends. Applications can use SDL types and functions directly. The library incorporates the static SDL3 dependency into its shared or static build.

## Window ownership

`SAL_WINDOW` holds an SDL window, renderer, user data pointer and close flag. The caller supplies the structure; SAL creates and destroys the SDL resources associated with it.

Use a fresh structure for creation. Do not create another window over a live structure. `SAL_DestroyWindow()` releases the renderer and window and resets the structure.

## Subwindows

`SAL_CreateSubwindow()` creates a separate SDL window and renderer and associates the window with a parent through SDL. It does not implement an in-window modal dialog or automatically block parent input. Destroy child windows before their parent.

## Current scope

SAL currently provides initialization and window lifecycle functions. Applications handle events and rendering directly through SDL3.

See the [API reference](../API/README.md) for the current interfaces.
