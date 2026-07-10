# {{PROJECT_NAME}} — Gemini AI 규칙

## 원칙

이 저장소의 공통 AI 작업 규칙 원본은 루트 `AGENTS.md`다. Gemini는 먼저 이 파일을 읽고
그 안의 문서 선택·코드 작업·검증·종료 절차를 따른다.

## 필수 참조

아래 순서로 반드시 읽고 작업한다.

1. `AGENTS.md` — 모든 에이전트가 공유하는 규칙 원본
2. `AGENTS.md`의 "문서 선택 규칙"에서 현재 작업에 해당하는 문서
3. 반복 절차가 필요하면 `.claude/skills/*/SKILL.md`의 같은 이름 skill 원본

## 프로젝트 문서 (역할별 분리)

- 전체 지도: `docs/README.md`
- 설명(자연어): `docs/projects/{{PROJECT}}/guide/*.md`
- 코드 수정/탐색: `docs/projects/{{PROJECT}}/code/{{PROJECT}}.code.md`
- 코드 수정 전 연관·소유권: `docs/projects/{{PROJECT}}/code/{{PROJECT}}.edges.md`
- 코드 변경 후 검증: `docs/projects/{{PROJECT}}/verification/verification.md`
- 외부 규격: `docs/projects/{{PROJECT}}/reference/*.md`

> 자연어 이해는 guide만, 코드 수정은 code만 로드해 토큰 낭비를 줄인다.

## Gemini 어댑터 규칙

- `.claude/` 폴더는 Gemini가 자동으로 읽지 않는다. 위 경로를 명시적으로 읽어야 한다.
- Claude Code의 `/plan`·`/review`·`/update-docs`·`/prepare-commit` 슬래시 명령은 Gemini에서 자동 발동하지 않는다. 같은 작업이 필요하면 해당 `.claude/skills/*/SKILL.md`를 직접 읽고 절차를 수행한다. (`review`는 하네스 내장 도구 없이 자립 절차만 수행한다.)
- Claude Code와 Codex의 `finish-check` Stop hook은 Gemini에서 자동 실행된다고 가정하지 않는다. 작업 종료 전 아래 수동 체크를 수행한다.
  - 코드 수정이 있으면 `git status --porcelain`으로 변경 파일을 확인한다.
  - 동작·구조·규약이 바뀌었으면 `.claude/skills/update-docs/SKILL.md` 절차로 문서를 갱신한다.
  - 작업이 일단락되고 추적 파일 변경이 있으면 `.claude/skills/prepare-commit/SKILL.md`에 따라 커밋 메시지만 제시한다. Gemini가 직접 `git commit`·`git push`하지 않는다.
- 에러 리포트는 `docs/reports/yyyy-MM-dd.md` 형식으로 작성한다.
