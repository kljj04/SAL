# 코드 작성 규칙

[문서 목차](README.md) · [English](../en_US/Directions.md)

## 네이밍

함수, 변수, 인자, 구조체 멤버에는 PascalCase를 사용하고 기존 축약어를 유지합니다. 구조체 타입 이름과 매크로는 대문자 스네이크 케이스를 사용합니다. 공개 SAL 함수에는 `SAL_` 접두사를 붙입니다.

## 포맷

Allman 중괄호와 공백 4칸 들여쓰기를 사용하며 탭은 사용하지 않습니다. 포인터 별표는 선언자 쪽에 배치합니다. 인자 목록이 길다는 이유만으로 줄바꿈하지 않습니다. 인자가 없는 함수에는 `VOID`를 명시합니다.

```c
STATIC VOID ResetWindow(SAL_WINDOW *Window)
{
    if (Window != NULL)
    {
        *Window = (SAL_WINDOW) {0};
    }
}
```

`./Scripts/Run.sh --format`으로 저장소의 clang-format 설정을 적용합니다.

## 주석과 문서화

소스 파일 상단에 프로젝트 기준 경로, 프로젝트 이름 및 저작권 헤더를 작성합니다. 일반 구현 주석은 지양하고 명확한 이름과 제어 흐름으로 표현합니다.

공개 API 문서에는 기존 Inxygen `///` 블록을 사용합니다. 생성된 영문 API 참조는 두 언어에서 공유합니다. 관리자 전용 생성 명령은 `./Scripts/Run.sh --updatedocs`이며 로컬 문서 생성 스크립트와 Inxygen 설치가 필요합니다.
