# {{PROJECT_NAME}} — AI 마스터 규칙

> 이 파일은 **세션 시작 시 자동 로드**되는 AI의 영속 메모리다. **200줄 이하로 유지**한다(길면 준수율 하락).
> 상세 규칙은 `.claude/rules/*.md`로 분리해 **필요할 때만** 읽게 한다(토큰 절약).

## 필수 참조 문서

| 문서 | 내용 |
|------|------|
| `.claude/rules/ai-behavior.md` | 답변 지침, 코드 기반 추론, 검증·디버깅 규칙 |
| `.claude/rules/coding-rules.md` | 아키텍처·패턴·안티패턴 (프로젝트별로 채움) |
| `.claude/rules/commit-convention.md` | 커밋 메시지 형식·절차 (AI는 메시지만 작성, commit은 사용자) |

## 선택 참조 문서 (트리거 키워드 포함 시에만 읽음)

| 문서 | 트리거 키워드 |
|------|-------------|
| `.claude/rules/{{TOPIC}}.md` | {{KEYWORD1}}, {{KEYWORD2}} |

## 프로젝트 문서 (역할별 분리 — 필요한 역할만 로드)

> 전체 지도: `docs/README.md`. 문서는 **guide(설명) / code(코드맵) / edges(연관·소유권) / verification(검증) / reference / analysis / plan**으로 역할 분리.
> **자연어 이해는 guide만, 코드 수정은 code만 로드**해 토큰을 아낀다.

| 상황 | 읽을 문서 |
|------|----------|
| 프로젝트 개요/목적 | `docs/projects/{{PROJECT}}/guide/overview.md` |
| **코드 수정/탐색** | `docs/projects/{{PROJECT}}/code/{{PROJECT}}.code.md` |
| **코드 수정 전 연관·소유권 확인 ★필수★** | `docs/projects/{{PROJECT}}/code/{{PROJECT}}.edges.md` |
| 코드 변경 후 검증 | `docs/projects/{{PROJECT}}/verification/verification.md` |
| 코드 변경 후 문서 갱신 | `{{PROJECT}}.code.md` 역방향 매핑 → `/update-docs` 스킬 |

## 문서 파일명 규칙

- **소문자 kebab-case** (`foo-bar.md`), 약자도 소문자, camelCase·공백·`_` 금지.
- 폴더가 곧 역할이므로 역할 접두/접미를 파일명에 붙이지 않는다.
- 예외: `code/`는 `{{PROJECT}}.code.md`·`{{PROJECT}}.edges.md`, `reports/`는 `yyyy-MM-dd.md`.

---

> **채우는 법**: `docs/FILL-GUIDE.md` 참조. `{{...}}` 플레이스홀더를 프로젝트 값으로 치환하고,
> 안 쓰는 행은 삭제한다. 이 파일이 200줄을 넘기 시작하면 rules/로 더 쪼갠다.
