#!/usr/bin/env bash
# Scripts/Run.sh
# SAL Project
# Copyright (C) 2026 SAL Developer kljj04

set -euo pipefail

PrintUsage()
{
    cat <<'USAGE'
SAL Builder

Usage: Scripts/Run.sh [command] [platform] [build type] [make arguments]

Commands:
  --build             Build SAL and test executable (default)
  --test              Alias for --build
  --run               Build and run Linux test executable
  --rebuild           Clean all outputs, then build SAL and test executable
  --clean, -c         Remove all build outputs
  --format, -f        Format C sources and headers
  --help, -h          Show this help

Platforms:
  --linux             Build for Linux (Makefile default)
  --win64, --windows  Build for 64-bit Windows
  --all               Build for both platforms

Build types:
  --shared            Build a shared library (Makefile default)
  --static            Build a static library

Example: Scripts/Run.sh --build --linux --static -j4
USAGE
}

RootDir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
Action=Build
Target=All
Platform=
BuildType=
MakeArgs=()

while (( $# > 0 )); do
    case "$1" in
        --build) Action=Build ;;
        --test) Action=Build ;;
        --run) Action=Run ;;
        --rebuild) Action=Rebuild ;;
        --clean|-c) Action=Clean ;;
        --format|-f) Action=Format ;;
        --help|-h|help) PrintUsage; exit 0 ;;
        --linux) Platform=LINUX; Target=All ;;
        --win64|--windows) Platform=WIN64; Target=All ;;
        --all) Platform=; Target=BuildAll ;;
        --shared) BuildType=SHARED ;;
        --static) BuildType=STATIC ;;
        --updatedocs)
            if [[ ! -x Scripts/Docs.sh ]]; then
                echo "Documentation generation is only available in the maintainer environment." >&2
                exit 1
            fi
            exec Scripts/Docs.sh
            ;;
        *) MakeArgs+=("$1") ;;
    esac
    shift
done

if [[ "$Action" == Run ]]; then
    if [[ "$Target" == BuildAll || "$Platform" == WIN64 ]]; then
        printf 'Run requires Linux.\n' >&2
        exit 1
    fi
    Target=Run
fi

if [[ -n "$Platform" ]]; then
    MakeArgs+=("PLATFORM=$Platform")
fi

if [[ -n "$BuildType" ]]; then
    MakeArgs+=("BUILD_TYPE=$BuildType")
fi

RunMake()
{
    local Stage="$1"
    local Started=$SECONDS
    local Status

    printf '\n%s[%s]%s\n' "$Accent" "$Stage" "$Reset" >&2
    if make -C "$RootDir" -f Makefiles/Makefile "-j$Jobs" "${MakeArgs[@]}" "$Stage"; then
        return 0
    else
        Status=$?
        printf '\n%s[FAILED]%s %s · %ds · exit %d\n' "$Red" "$Reset" "$Stage" "$((SECONDS - Started))" "$Status" >&2
        return "$Status"
    fi
}

Accent=
Green=
Red=
Reset=
if [[ -t 2 && ${TERM:-dumb} != dumb && ! ${NO_COLOR+x} ]]; then
    Accent=$'\033[1;38;2;137;180;250m'
    Green=$'\033[38;2;166;227;161m'
    Red=$'\033[38;2;243;139;168m'
    Reset=$'\033[0m'
fi

Jobs="$(nproc)"
Started=$SECONDS
printf '%sSAL Builder%s  /  %s\n' "$Accent" "$Reset" "$Action" >&2
if [[ "$Action" == Build || "$Action" == Rebuild || "$Action" == Run ]]; then
    PlatformLabel="${Platform:-Makefile default}"
    TypeLabel="${BuildType:-Makefile default}"
    for Arg in "${MakeArgs[@]}"; do
        case "$Arg" in
            PLATFORM=*) PlatformLabel="${Arg#*=}" ;;
            BUILD_TYPE=*) TypeLabel="${Arg#*=}" ;;
        esac
    done
    if [[ "$Target" == BuildAll ]]; then
        PlatformLabel='LINUX + WIN64'
    fi
    printf '  Platform  %s\n  Library   %s\n' "$PlatformLabel" "$TypeLabel" >&2
fi

case "$Action" in
    Build|Run) RunMake "$Target" ;;
    Rebuild)
        RunMake Clean
        RunMake "$Target"
        ;;
    Clean|Format) RunMake "$Action" ;;
esac

printf '\n%s[DONE]%s %s · %ds\n' "$Green" "$Reset" "$Action" "$((SECONDS - Started))" >&2
