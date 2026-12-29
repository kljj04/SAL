# Build

[Documentation](README.md) · [한국어](../ko_KR/Build.md)

## Requirements

The build uses Bash, GNU Make, Clang with GNU C23 support, LLD, llvm-ar, CMake, Python 3 and Git. Linux SDL3 development dependencies depend on the enabled backends. The Windows target additionally requires an x86_64 MinGW-w64 toolchain. Formatting uses clang-format-21.

SDL3 release 3.4.2 is built as a static dependency. If the SDL3 source is absent, the build attempts to clone it.

## Build and run

Run commands from the repository root.

```bash
./Scripts/Run.sh --build
./Scripts/Run.sh --run
```

The default build targets Linux and produces a shared library and a test executable. The run command is Linux-only.

## Build options

| Option | Purpose |
| --- | --- |
| `--linux` | Linux target |
| `--win64` | 64-bit Windows target |
| `--all` | Both platforms |
| `--shared` | Shared library |
| `--static` | Static library |
| `--rebuild` | Clean and rebuild |
| `--clean` | Remove build outputs |
| `--format` | Format project C sources and headers |

For example:

```bash
./Scripts/Run.sh --build --linux --static
./Scripts/Run.sh --build --win64 --shared
```

## Outputs

Build outputs are under `Build/Binaries/<platform>/<build type>/`. Linux produces `libsal.so` or `libsal.a`; Windows produces `sal.dll` with an import library or `libsal.a`. The test executable is built alongside the library.

## Next steps

See [Getting started](GettingStarted.md) and the [API reference](../API/README.md).
