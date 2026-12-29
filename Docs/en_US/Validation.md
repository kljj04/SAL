# Validation

[Documentation](README.md) · [한국어](../ko_KR/Validation.md)

## Build checks

From the repository root, build each required platform and library type:

```bash
./Scripts/Run.sh --build --linux --shared
./Scripts/Run.sh --build --linux --static
./Scripts/Run.sh --build --win64 --shared
./Scripts/Run.sh --build --win64 --static
```

A successful build checks compilation and linking, not graphical behavior on the target operating system.

## Runtime checks

On Linux, run the bundled test:

```bash
./Scripts/Run.sh --run
```

Verify that the window appears, can be resized and closes normally. The current test renders a background and processes SDL quit events. It is not a comprehensive automated test suite.

For window API changes, additionally check failure paths, child-before-parent cleanup and repeated create/destroy cycles. These are suggested manual checks, not existing automated tests.

## Reporting issues

Record the platform, library type, compiler, SDL video backend, command and error output. Include a minimal reproducer when possible.
