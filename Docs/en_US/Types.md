# Types and conventions

[Documentation](README.md) · [한국어](../ko_KR/Types.md)

## Basic types

SAL uses the aliases in `Types.h` in its public interfaces.

| Type | Meaning |
| --- | --- |
| `BOOLEAN` | Unsigned 8-bit value; use `TRUE` and `FALSE` |
| `INT8` through `INT64` | Fixed-width signed integers |
| `UINT8` through `UINT64` | Fixed-width unsigned integers |
| `INTN`, `UINTN` | Pointer-sized signed and unsigned integers |
| `USIZE` | Object size, based on `size_t` |
| `STRING`, `CSTRING` | Mutable and const-qualified character pointers |
| `PVOID`, `PCVOID` | Mutable and const-qualified void pointers |

`BOOLEAN` is not the C built-in Boolean type. The aliases do not imply ownership of the referenced storage.

## Compiler extensions

The header also defines 128-bit integer aliases, floating-point aliases and compiler attributes. Where `__BITINT_MAXWIDTH__` is defined, `INT(N)` and `UINT(N)` provide signed and unsigned bit-precise integer types. These extensions depend on compiler and target support.

Use fixed-width types when a fixed representation matters; do not assume that `LONG` has the same width on Linux and Windows.

## API visibility

`SAL_API` marks public functions and `SAL_INTERNAL` marks hidden interfaces through compiler visibility attributes. These macros are not a substitute for checking the exported symbols of a particular binary.
