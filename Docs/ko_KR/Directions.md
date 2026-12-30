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

소스 파일 상단에 프로젝트 기준 경로, 프로젝트 이름 및 저작권 헤더를 작성합니다. 일반 구현 주석은 사용하지 않고 명확한 이름과 제어 흐름으로 표현합니다.

공개 API 문서는 UTF-8 [InxFile](../Inx)에 작성합니다. C 파일의 위치를 따라 `SAL/Source/Main/SAL_Main.c`에 대응하는 문서는 `Docs/Inx/Source/Main/SAL_Main.inx`에 두고, 헤더에만 있는 심볼은 `Docs/Inx/Include` 아래에 둡니다.

`[심볼명]` 섹션에 `en_US|Key>`와 `ko_KR|Key>`를 한 쌍으로 작성합니다. 이름 있는 매개변수는 `Param.Name>`, 가변 인자는 `Param.*>`로 적습니다. Inxygen이 C 파일에서 선언을 가져오며, 선언을 찾지 못할 때만 두 언어에 공통으로 쓰는 `Signature>`를 추가합니다.

생성 방법은 [기여 안내](../../CONTRIBUTION.md#api-documentation)를 참고하세요. [한국어 API 참조](API/README.md)의 내용은 InxFile을 수정해서 갱신합니다.
