# THIS PROJECT HAS BEEN RENAMED

> [!WARNING]
> SAL has been renamed to [XADF](https://github.com/kljj04/XADF)
> (eXtended Application Development Framework).
>
> This repository is archived and is no longer actively maintained.
> All future development will take place in the XADF repository.

# SAL

[![License: MIT-0](https://img.shields.io/badge/License-MIT--0-blue?style=flat-square)](LICENSE)
![Language: C23](https://img.shields.io/badge/Language-C23-A8B9CC?style=flat-square&logo=c&logoColor=white)
[![SDL3](https://img.shields.io/badge/SDL-3.4.2-blue?style=flat-square)](https://wiki.libsdl.org/SDL3/FrontPage)
![Platforms](https://img.shields.io/badge/Platforms-Linux%20%7C%20Windows-lightgrey?style=flat-square)

SAL (SDL Abstraction Layer) is a C library built on SDL3. It provides a small set of higher-level interfaces while retaining direct access to SDL.

## Project overview

- SDL3 initialization and shutdown
- Window and renderer creation
- Native parent-associated windows
- Shared and static library builds for Linux and 64-bit Windows

SAL is in early development. Event handling and rendering currently use SDL3 directly.

## Getting started

From the repository root on Linux:

```bash
./Scripts/Run.sh --run
```

See the [build guide](Docs/en_US/Build.md) for requirements and build options.

## Documentation

[English documentation](Docs/en_US/README.md) · [한국어 문서](Docs/ko_KR/README.md) · [API reference](Docs/en_US/API/README.md) · [API 참조](Docs/ko_KR/API/README.md)

## License

SAL is licensed under MIT No Attribution (MIT-0). See [LICENSE](LICENSE). SDL3 retains its own license.
