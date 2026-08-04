# {{PROJECT_NAME}} 문서 지도

> 인수인계·탐색용 진입점. 문서는 **역할별로 분리**돼 있다 — 자연어 설명과 코드 정보를 섞지 않는다.
> (사람: 필요한 역할만 읽음 / AI: 필요한 한 덩이만 로드해 토큰 절약 + 안 썩음)

## 문서 역할

| 역할 | 내용 | 코드 포함 | 어디 |
|------|------|:--:|------|
| **설명(Guide)** | 목적·동작원리·기술스택·데이터흐름. **자연어만** | ❌ | `projects/<p>/guide/` |
| **코드맵(CodeMap)** | 기능→파일/클래스/메서드, 구조체, 배치규칙 | ✅ | `projects/<p>/code/<p>.code.md` |
| **엣지맵(Edges)** | 연관 엣지·데이터 소유권 경계·의미론적 충돌 | ✅ | `projects/<p>/code/<p>.edges.md` |
| **검증(Verification)** | 자동/수동 검증 명령·성공 기준·검증 불가 보고 규칙 | △ | `projects/<p>/verification/verification.md` |
| **도메인 레퍼런스** | 외부 규격·인터페이스 사실(API/프로토콜/포맷) | △ | `projects/<p>/reference/`, `reference/` |
| **분석/리포트** | 특정 시점 측정·디버깅·버그 진단 | △ | `projects/<p>/analysis/`, `reports/` |
| **계획(Plan)** | `plan` skill의 착수 합의 산출물(`plan/{{feature}}.md`) + 진행 중 작업·백로그·리팩토링 후보 | △ | `plan/` |
| **아키텍처 설계(Design)** | 횡단 **확정** 아키텍처 설계서 | △ | `design/` |

> **분리 기준**: 확정 아키텍처=design, 할 일=plan, 버그/측정 진단=analysis. 섞지 않는다.
> plan/ 안에서도 착수 합의 산출물(`{{feature}}.md`, `plan` skill이 생성)과 백로그성 메모는 파일로 구분한다.

## 폴더 구조
```
docs/
  README.md                ← 이 파일
  FILL-GUIDE.md            ← 템플릿 채우는 법 (최초 1회 읽고 지워도 됨)
  coding-rules.md          ← 필수 코딩 규칙의 상세 근거·예시 (없으면 삭제 가능)
  projects/<p>/
    guide/      설명(자연어)
    code/       <p>.code.md(코드맵) + <p>.edges.md(연관·소유권)
    verification/ verification.md(검증 지침)
    reference/  외부 규격
    analysis/   측정·버그 진단
  plan/         진행 중 작업·후보
  design/       확정 아키텍처 설계(횡단)
  reports/      yyyy-MM-dd.md 에러 리포트
```

## 원칙
- **가이드엔 파일경로·클래스명·줄번호를 넣지 않는다.** 그건 코드맵으로.
- 코드맵은 줄번호 대신 **파일+심볼**로. 줄번호는 빨리 썩는다.
- 검증 문서는 "무엇을 실행/확인해야 하는가"만 적고, 테스트 프레임워크별 긴 설명은 실제 프로젝트에서 필요할 때 분리한다.
- 새 로직이 생기면 `guide/<logic>.md` 1개 + 코드맵에 섹션 1개 + 역방향 매핑 표에 행 1개.
