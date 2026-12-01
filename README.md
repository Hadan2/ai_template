# AI Workflow Template

AI 코딩 에이전트(Claude Code, Codex 등)와 작업할 때 반복되는 고통 — **매번 컨텍스트 설명 / 연관·충돌 경고 / 문서화 지시** — 을 문서 구조와 hook으로 옮긴 워크플로우 골격.

언어·프레임워크·플랫폼에 중립적이다. 웹·앱·게임·데스크톱 어디에 클론해도 같은 골격이 그대로 쓰인다.

## 무엇이 들어있나

| 구성 | 역할 |
|---|---|
| `AGENTS.md` | 모든 에이전트가 공유하는 공통 규칙 **원본**(150줄 이하 유지) |
| `.agents/skills/` | `plan`·`review`·`update-docs`·`prepare-commit` 절차의 **원본** |
| `.agents/hooks/finish-check.mjs` | 문서 검토 → 커밋 절차를 순서대로 알리는 Stop hook **원본** |
| `.claude/CLAUDE.md` | `AGENTS.md` import + Claude Code 어댑터 |
| `.claude/skills/` | 원본을 가리키는 얇은 래퍼(Claude 슬래시 명령용) |
| `.claude/settings.json` | Claude Code hook 등록 + 명령 권한 설정 |
| `.codex/hooks.json` | Codex Stop hook 등록 |
| `.codex/rules/safety.rules` | Codex 명령 차단 정책(기본은 비어 있음, 필요 시 프로젝트가 채움) |
| `docs/` | 역할 분리 문서 체계(guide/code/edges/verification/reference/analysis/plan/design) |
| `docs/projects/_example/code/*.edges.md` | **이 템플릿의 핵심** — 연관 엣지·데이터 소유권 경계 |

**하네스 폴더는 호출만 한다.** 절차와 hook의 원본은 전부 `.agents/`에 있고, `.claude/`·`.codex/`는
그 원본을 가리키는 등록 파일이다. 새 하네스를 붙일 때도 원본을 복제하지 않는다.

## 요구 사항

- **git** — Stop hook이 변경 집합을 판단하는 기준.
- **Node 18+** — hook 스크립트 실행용. 외부 패키지는 쓰지 않는다.

## 시작하기

1. 이 레포를 새 프로젝트 루트에 복사.
2. `docs/FILL-GUIDE.md`를 읽고 순서대로 채운다.
3. `git init` + 첫 커밋(Stop hook이 git 위에서 작동).
4. Codex를 쓰면 `.codex/README.md`의 절차로 hooks 기능을 켜고 hook을 승인한다.
   실행되지 않는 환경에서는 `AGENTS.md`의 수동 종료 절차를 따른다.

## 설계 원칙

- **노드가 아니라 엣지를 적는다** — "기능이 무엇인가"는 AI가 코드로 알지만, "기능이 어떻게 엮이고 무엇이 외부 소유인가"는 매번 재탐색한다. 그걸 `edges.md`에 1회 적어 재설명을 없앤다.
- **책임 분리** — 항상 지킬 결론은 `AGENTS.md`, 의미 판단이 필요한 반복 절차는 skill, 고정된 실행 시점의 검사는 hook, 금지 명령은 permissions/rules가 담당한다.
- **원본 하나** — 규칙·절차·hook마다 원본은 한 곳이다. 하네스별 파일은 원본을 가리킬 뿐 복제하지 않는다.
- **중립 골격** — 특정 언어·프레임워크·OS·셸을 전제하지 않는다. 프로젝트 고유값은 전부 `{{...}}` 자리로 남긴다.
- **빈 칸 있는 골격** — 발명이 아니라 추출. 골격만 주고 구체 내용은 각 프로젝트가 채운다. 안 쓰는 부분은 지운다(YAGNI).

## 출처/영감
- Anthropic — Effective context engineering for AI agents / Effective harnesses for long-running agents
- 패턴 참고: claude-code-showcase, ponytail
