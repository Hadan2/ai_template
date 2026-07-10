# AI Workflow Template

AI 코딩 에이전트(Claude Code 등)와 작업할 때 반복되는 고통 — **매번 컨텍스트 설명 / 연관·충돌 경고 / 문서화 지시** — 을 문서 구조와 hook으로 옮긴 워크플로우 골격.

## 무엇이 들어있나

| 구성 | 역할 |
|---|---|
| `AGENTS.md` | Claude Code와 Codex가 공유하는 공통 규칙 원본(150줄 이하 유지) |
| `.claude/CLAUDE.md` | `AGENTS.md` import + Claude Code 전용 어댑터 |
| `.claude/rules/` | 코드 경로에 따라 로드되는 상세 근거·예시 |
| `.claude/skills/` | `plan`·`review`·`update-docs`·`prepare-commit` 반복 작업 절차의 원본 |
| `.agents/skills/` | Codex가 공통 skill을 발견하기 위한 얇은 래퍼 |
| `.claude/hooks/finish-check.sh` | 문서 검토 → 커밋 제안을 순서대로 알리는 Stop hook |
| `.codex/hooks.json` | Codex 프로젝트 로컬 Stop hook 설정 |
| `.codex/hooks/finish-check.ps1` | Codex용 작업 종료 검사 어댑터 |
| `.codex/rules/safety.rules` | Codex의 `git commit`·`git push` 요청 차단 |
| `docs/` | 역할 분리 문서 체계(guide/code/edges/reference/analysis/plan/design) |
| `docs/projects/_example/code/*.edges.md` | **이 템플릿의 핵심** — 연관 엣지·외부 소유 데이터 경계 |

## 시작하기

1. 이 레포를 새 프로젝트 루트에 복사.
2. `docs/FILL-GUIDE.md`를 읽고 순서대로 채운다.
3. `.claude/hooks/finish-check.sh`와 `.codex/hooks/finish-check.ps1`의 코드 확장자 정규식을 프로젝트 언어에 맞춘다.
4. `git init` + 첫 커밋(Stop hook이 git 위에서 작동).
5. Codex에서 프로젝트를 trusted로 열고 `.codex/hooks.json` hook을 승인한다(구체 절차: `.codex/README.md`). 실행되지 않는 환경에서는 `AGENTS.md`의 수동 종료 절차를 따른다.

## 설계 원칙

- **노드가 아니라 엣지를 적는다** — "기능이 무엇인가"는 AI가 코드로 알지만, "기능이 어떻게 엮이고 무엇이 외부 소유인가"는 매번 재탐색한다. 그걸 `edges.md`에 1회 적어 재설명을 없앤다.
- **책임 분리** — 항상 지킬 결론은 `AGENTS.md`, 의미 판단이 필요한 반복 절차는 skill, 고정된 실행 시점의 검사는 hook, 금지 명령은 permissions/rules가 담당한다.
- **공통 원본 하나** — Codex는 `AGENTS.md`를 직접 읽고 Claude Code는 `@../AGENTS.md` import로 같은 내용을 받는다. 공통 규칙을 에이전트별 파일에 복제하지 않는다.
- **빈 칸 있는 골격** — 발명이 아니라 추출. 골격만 주고 구체 내용은 각 프로젝트가 채운다. 안 쓰는 부분은 지운다(YAGNI).

## 출처/영감
- Anthropic — Effective context engineering for AI agents / Effective harnesses for long-running agents
- 패턴 참고: claude-code-showcase, ponytail
