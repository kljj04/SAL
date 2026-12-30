# SAL Development Instructions

## Scope
These instructions apply to work in the SAL repository. Follow the existing implementation and `.clang-format` before making changes. Make targeted edits; do not rewrite unrelated code or documents. Do not commit, push, reset, clean, or discard the maintainer's changes unless explicitly requested.

## Project
- SAL stands for SDL Abstraction Layer. It is a C library built on SDL3, not a replacement for SDL3. Keep direct SDL access available to applications.
- Prefer designs that work with native Wayland and its compositor restrictions. Keep Linux/X11 and Windows compatibility; do not assume Wayland allows global window positioning or unrestricted pointer capture.
- Main locations: `Common/Types.h` (types and macros), `SAL/Include` (headers), `SAL/Source` (implementation), `Tests` (smoke test), `Makefiles` and `Scripts` (build), `Docs` (documentation).
- Public symbols typically use the `SAL_` prefix. Check existing APIs before introducing a new abstraction.

## Naming and C Style
- Functions, variables, function parameters, and structure members: PascalCase with established abbreviations, e.g. `SAL_CreateWindow`, `Window`, `EventCallback`.
- Structure types and macros: SCREAMING_SNAKE_CASE, e.g. `SAL_WINDOW_SETTINGS`, `SAL_API`.
- Use Allman braces, 4 spaces, never tabs. Keep the function name immediately adjacent to `(`, e.g. `SAL_Init(VOID)`. Put a space after control keywords: `if (...)`, `while (...)`.
- No-argument function declarations and definitions use `VOID`. Keep long function parameter and call argument lists on one line.
- Keep pointer asterisks adjacent to the pointer declarator, as configured in `.clang-format`.
- Use the aliases and macros already available in `Common/Types.h` (`VOID`, `BOOLEAN`, `INT32`, `UINT64`, `CSTRING`, `CONST`, `STATIC`, etc.) where consistent with existing code. Target GNU C23 with Clang.

## Comments and Documentation
- Every new C or C header file starts with this exact banner, adjusted to its project-root-relative path:
  ```c
  // SAL/Source/Module/File.c
  // SAL Project
  // Copyright (C) 2026 SAL Developer kljj04
  ```
- Do not add ordinary implementation comments. Keep the required file banner.
- Document public APIs in UTF-8 InxFiles under `Docs/Inx/Source` or `Docs/Inx/Include`, matching the C file tree.
- Write a `[Symbol]` section with paired `en_US|Key>` and `ko_KR|Key>` fields. Use `Param.Name>` for named arguments, `Param.*>` for variadic arguments, and `Member.Name>` for documented structure members.
- Skip implementation helpers marked `SAL_INTERNAL` or `SAL_HIDDEN`. Keep the current reference focused on public functions and macros.
- Generate the API references under `Docs/en_US/API` and `Docs/ko_KR/API` with `--tree`. Update InxFiles to change the generated pages. See `CONTRIBUTION.md` for the command.

## API and Resource Safety
- Preserve the project's current caller-owned `SAL_WINDOW` model and existing SDL resource ownership unless a change is explicitly requested.
- `SAL_WINDOW` addresses are used as SDL property values. Avoid moving a live structure without updating that mapping.
- The SDL renderer/window are destroyed by `SAL_DestroyWindow`; destroy native child windows before their parent.
- Follow the current source when determining whether a planned feature is implemented. A settings structure's presence does not imply window creation consumes it: verify function signatures first.
- SDL and Wayland focus, capture, and decoration behavior may differ. Prefer observing concrete SDL events, SDL errors, and the backend rather than assuming a single cause.

## Build and Verification
- From the repository root, use `./Scripts/Run.sh --build` for the default Linux shared build and tests.
- Use `./Scripts/Run.sh --run` to launch the Linux test app when an interactive graphical session is available.
- Optional configurations: `--linux`, `--win64`, `--shared`, `--static`, `--all`. Avoid `--rebuild` or `--clean` unless necessary, because they delete build outputs.
- Use `./Scripts/Run.sh --format` only when repository-wide formatting is desired; otherwise format changed files selectively with clang-format-21.
- For documentation generation, `./Scripts/Run.sh --updatedocs` requires the maintainer-local script and Inxygen installation. Do not run it unless documentation regeneration is requested.
- Report what was changed and what was actually built or tested. Never claim a successful build or test without running it.

## Working Tree
- Check `git status --short` before editing. Keep unrelated modified, staged, and untracked files intact, including generated documentation.
- Do not access `/home/kljj04/바탕화면/개발/__RECOVERY__` or any descendant, including via recursive searches.
- Read `CONTRIBUTION.md` for the public contribution guidelines.
