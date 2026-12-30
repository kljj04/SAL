# Contributing to SAL

Thank you for your interest in SAL (SDL Abstraction Layer).

## Before contributing

- Read the [project documentation](Docs/README.md) and [coding conventions](Docs/en_US/Directions.md).
- Check existing issues and pull requests before starting substantial work.
- Discuss major API changes, new dependencies, or architectural changes before implementing them.
- Keep contributions focused and preserve direct access to SDL3.

## Development environment

SAL uses GNU C23, Clang, GNU Make, LLD, llvm-ar, CMake, Python 3, and Bash. SDL3 is built as a static dependency. See the [build guide](Docs/en_US/Build.md) for platform-specific requirements.

Run commands from the repository root:

```bash
./Scripts/Run.sh --build
./Scripts/Run.sh --run
```

Native Wayland support is a development priority. Preserve X11/Xwayland and Windows compatibility. Do not assume unrestricted pointer capture or global window positioning on Wayland.

## Coding conventions

- Follow the repository's `.clang-format` configuration.
- Use PascalCase for functions, variables, parameters, and structure members; retain established abbreviations.
- Use SCREAMING_SNAKE_CASE for structure types and macros.
- Use Allman braces, four spaces, and no tabs.
- Do not insert a space between a function name and its opening parenthesis. Insert a space after control keywords.
- Use `VOID` for empty function parameter lists and existing aliases from `Common/Types.h`.
- Keep parameter and argument lists on a single line.
- Preserve the project header in each source file. For new files, use the correct repository-relative path:

```c
// SAL/Source/Module/File.c
// SAL Project
// Copyright (C) 2026 SAL Developer kljj04
```

Do not add ordinary implementation comments. Use descriptive names and clear control flow. Public API documentation is an exception.

## API documentation

Document public symbols in UTF-8 `.inx` files under `Docs/Inx/Source` or `Docs/Inx/Include`, matching the C file that defines the symbol. For example, `SAL/Source/Main/SAL_Main.c` is documented in `Docs/Inx/Source/Main/SAL_Main.inx`.

```text
[SAL_Log]
en_US|Desc> Writes a formatted message to the application log.
ko_KR|Desc> 서식을 적용한 메시지를 애플리케이션 로그에 기록합니다.
en_US|Param.Message> printf-style format string.
ko_KR|Param.Message> printf 형식의 서식 문자열입니다.
en_US|Param.*> Additional arguments matching the format specifiers.
ko_KR|Param.*> 서식 지정자에 대응하는 추가 인자입니다.
```

Use the same keys for both languages. Use `Member.Name>` for documented structure members and document ownership, lifetime, and platform limitations where relevant. Skip internal helpers marked `SAL_INTERNAL` or `SAL_HIDDEN`. Inxygen discovers declarations from the C files specified by `--in`.

With [Inxygen](https://github.com/kljj04/Inxygen) on your PATH, regenerate both API references from the repository root:

```sh
inxygen --in SAL --inx Docs/Inx \
    --lang ko_KR --out Docs/ko_KR/API \
    --lang en_US --out Docs/en_US/API \
    --tree
```

Update the InxFiles to change generated API pages. If a symbol is removed or its generated path changes, remove the obsolete generated page from both API trees. Maintainers with the local script can also use `./Scripts/Run.sh --updatedocs`.


## Testing

Build the configurations affected by your changes:

```bash
./Scripts/Run.sh --build --linux --shared
./Scripts/Run.sh --build --linux --static
./Scripts/Run.sh --build --win64 --shared
./Scripts/Run.sh --build --win64 --static
```

For graphical changes, test the relevant behavior in a native Wayland session when available. Test other supported backends where practical. A successful compilation alone does not establish runtime correctness.

Report the configurations and runtime behavior actually tested, including any limitations.

## Submitting changes

- Keep commits focused and use descriptive commit messages.
- Explain the problem, proposed change, and verification in the pull request.
- Include reproduction steps, relevant logs, and platform information for bug fixes.
- Avoid unrelated formatting, generated build outputs, local IDE settings, and private configuration files.
- Do not include credentials or other private information.

## License

SAL is licensed under MIT No Attribution (MIT-0). Contributions to SAL are expected to be compatible with the project's [license](LICENSE). Respect the licenses of third-party dependencies and do not submit code that you lack permission to contribute.
