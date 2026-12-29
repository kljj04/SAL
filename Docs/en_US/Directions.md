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

Keep the project path, project name and copyright banner at the beginning of source files. Avoid ordinary implementation comments; use descriptive names and clear control flow.

Public API documentation uses the existing Inxygen `///` blocks. The generated English reference is shared by both documentation languages. The maintainer-only generation command is `./Scripts/Run.sh --updatedocs`; it requires the local documentation script and Inxygen installation.
