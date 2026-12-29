# SAL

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

[English documentation](Docs/en_US/README.md) · [한국어 문서](Docs/ko_KR/README.md) · [API reference](Docs/API/README.md)

## License

SAL is licensed under MIT No Attribution (MIT-0). See [LICENSE](LICENSE). SDL3 retains its own license.
