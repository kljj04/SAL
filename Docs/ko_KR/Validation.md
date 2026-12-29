# 검증

[문서 목차](README.md) · [English](../en_US/Validation.md)

## 빌드 검사

저장소 루트에서 필요한 플랫폼과 라이브러리 유형별로 빌드합니다.

```bash
./Scripts/Run.sh --build --linux --shared
./Scripts/Run.sh --build --linux --static
./Scripts/Run.sh --build --win64 --shared
./Scripts/Run.sh --build --win64 --static
```

빌드 성공은 컴파일과 링크 성공을 확인하는 것이며 대상 운영체제의 그래픽 동작까지 검증하지는 않습니다.

## 실행 검사

Linux에서는 포함된 테스트 프로그램을 실행합니다.

```bash
./Scripts/Run.sh --run
```

창이 표시되고 크기를 변경할 수 있으며 정상적으로 종료되는지 확인합니다. 현재 테스트는 배경을 렌더링하고 SDL 종료 이벤트를 처리합니다. 전체 기능을 검증하는 자동 테스트 모음은 아닙니다.

창 API를 변경했다면 실패 경로, 부모보다 하위 창을 먼저 해제하는 경우, 반복 생성과 해제도 검사합니다. 이는 권장 수동 검사이며 기존 자동 테스트를 의미하지 않습니다.

## 문제 보고

플랫폼, 라이브러리 유형, 컴파일러, SDL 비디오 백엔드, 실행 명령 및 오류 출력을 기록합니다. 가능하다면 최소 재현 코드도 포함합니다.
