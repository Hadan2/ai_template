# {{PROJECT_NAME}} — Codex AI 규칙

## 원칙

이 저장소의 AI 워크플로우 원본은 `.claude/CLAUDE.md`다. Claude Code와 Codex가 같은 절차를 타도록,
Codex는 먼저 원본을 읽고 그 안의 필수/선택 참조 규칙을 따른다.

## 필수 참조

아래 순서로 반드시 읽고 작업한다.

1. `.claude/CLAUDE.md` — 마스터 인덱스이자 공통 원본
2. `.claude/CLAUDE.md`의 "필수 참조 문서" 표에 적힌 모든 문서 (ai-behavior / coding-rules / commit-convention …)
3. 요청 키워드가 맞으면 `.claude/CLAUDE.md`의 "선택 참조 문서"도 읽기

## 프로젝트 문서 (역할별 분리)

- 전체 지도: `docs/README.md`
- 설명(자연어): `docs/projects/{{PROJECT}}/guide/*.md`
- 코드 수정/탐색: `docs/projects/{{PROJECT}}/code/{{PROJECT}}.code.md`
- 코드 수정 전 연관·소유권: `docs/projects/{{PROJECT}}/code/{{PROJECT}}.edges.md`
- 외부 규격: `docs/projects/{{PROJECT}}/reference/*.md`

> 자연어 이해는 guide만, 코드 수정은 code만 로드해 토큰 낭비를 줄인다.

## Codex 어댑터 규칙

- `.claude/` 폴더는 Codex가 자동으로 읽지 않는다. 위 경로를 명시적으로 읽어야 한다.
- Claude Code의 `/update-docs` 등 슬래시 명령은 Codex에서 자동 발동하지 않는다. 같은 요청을 받으면 해당 `.claude/skills/*/SKILL.md`를 직접 읽고 절차를 수행한다.
- Claude Code의 Stop hook(check-docs-sync / suggest-commit)은 Codex에서 자동 실행된다고 가정하지 않는다. Codex용 프로젝트 hook은 `.codex/hooks.json`에 별도로 둔다(프로젝트가 trusted이고 hook을 승인해야 실행됨). hook이 실행되지 않는 환경에서는 작업 종료 전 아래 수동 체크를 수행한다.
  - 코드 수정이 있으면 `git status --porcelain`으로 변경 파일을 확인한다.
  - 동작·구조·규약이 바뀌었으면 `.claude/skills/update-docs/SKILL.md` 절차로 문서를 갱신한다.
  - 작업이 일단락되고 추적 파일 변경이 있으면 `.claude/rules/commit-convention.md`에 따라 커밋 메시지만 제시한다. Codex가 직접 `git commit`하지 않는다.
- 에러 리포트는 `docs/reports/yyyy-MM-dd.md` 형식으로 작성한다.
