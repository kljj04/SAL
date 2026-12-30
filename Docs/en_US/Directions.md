# Coding conventions

[Documentation](README.md) · [한국어](../ko_KR/Directions.md)

## Naming

Use PascalCase for functions, variables, parameters and structure members, with established abbreviations retained. Use uppercase snake case for structure type names and macros. Public SAL functions use the `SAL_` prefix.

## Formatting

Use Allman braces, four spaces per indentation level and no tabs. Place pointer asterisks next to the declarator. Do not wrap parameter or argument lists merely because they are long. Use `VOID` for an empty parameter list.

```c
STATIC VOID ResetWindow(SAL_WINDOW *Window)
{
    if (Window != NULL)
    {
        *Window = (SAL_WINDOW) {0};
    }
}
```

Run `./Scripts/Run.sh --format` to apply the repository's clang-format configuration.

## Comments and documentation

Keep the project-relative path, project name and copyright banner at the beginning of source files. Do not add ordinary implementation comments; use descriptive names and clear control flow instead.

Document public APIs in UTF-8 [InxFiles](../Inx). Match the C file location: `SAL/Source/Main/SAL_Main.c` maps to `Docs/Inx/Source/Main/SAL_Main.inx`, and header-only symbols go under `Docs/Inx/Include`.

Use a `[Symbol]` section with paired `en_US|Key>` and `ko_KR|Key>` fields. Use `Param.Name>` for named parameters and `Param.*>` for variadic arguments. Inxygen reads declarations from C files; add a shared `Signature>` only if it cannot resolve one automatically.

See the [contribution guide](../../CONTRIBUTION.md#api-documentation) for regeneration. Update the InxFiles to change the generated [English API reference](API/README.md).
