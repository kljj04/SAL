# 빌드

[문서 목차](README.md) · [English](../en_US/Build.md)

## 요구사항

빌드에는 Bash, GNU Make, GNU C23을 지원하는 Clang, LLD, llvm-ar, CMake, Python 3, Git이 필요합니다. Linux에서 필요한 SDL3 개발 의존성은 활성화하는 백엔드에 따라 달라집니다. Windows 빌드에는 x86_64 MinGW-w64 툴체인이 추가로 필요합니다. 코드 포맷에는 clang-format-21을 사용합니다.

SDL3 release 3.4.2를 정적 의존성으로 빌드합니다. SDL3 소스가 없다면 빌드 과정에서 저장소 복제를 시도합니다.

## 빌드와 실행

프로젝트 루트에서 실행합니다.

```bash
./Scripts/Run.sh --build
./Scripts/Run.sh --run
```

기본 빌드는 Linux용 공유 라이브러리와 테스트 실행 파일을 생성합니다. 실행 명령은 Linux에서만 지원합니다.

## 빌드 옵션

| 옵션 | 용도 |
| --- | --- |
| `--linux` | Linux 대상 |
| `--win64` | 64비트 Windows 대상 |
| `--all` | 두 플랫폼 모두 |
| `--shared` | 공유 라이브러리 |
| `--static` | 정적 라이브러리 |
| `--rebuild` | 정리 후 다시 빌드 |
| `--clean` | 빌드 결과 제거 |
| `--format` | 프로젝트 C 소스와 헤더 포맷 |

사용 예시:

```bash
./Scripts/Run.sh --build --linux --static
./Scripts/Run.sh --build --win64 --shared
```

## 빌드 결과

결과물은 `Build/Binaries/<platform>/<build type>/`에 생성됩니다. Linux는 `libsal.so` 또는 `libsal.a`를, Windows는 임포트 라이브러리를 포함한 `sal.dll` 또는 `libsal.a`를 생성합니다. 테스트 실행 파일도 함께 빌드합니다.

## 다음 단계

[시작하기](GettingStarted.md)와 [API 참조](../API/README.md)를 참고합니다.
