# AI Workflow Template

AI 코딩 에이전트(Claude Code 등)와 작업할 때 반복되는 고통 — **매번 컨텍스트 설명 / 연관·충돌 경고 / 문서화 지시** — 을 문서 구조와 hook으로 옮긴 워크플로우 골격.

## 무엇이 들어있나

| 구성 | 역할 |
|---|---|
| `.claude/CLAUDE.md` | 세션 자동 로드되는 마스터 규칙(200줄 이하 유지) |
| `.claude/rules/` | 행동·코딩 규칙(필요할 때만 로드) |
| `.claude/skills/update-docs/` | 코드 변경 → 문서 동기화 스킬 |
| `.claude/hooks/check-docs-sync.sh` | 코드만 바뀌고 문서 안 바뀌면 리마인드하는 Stop hook |
| `.codex/hooks.json` | Codex 프로젝트 로컬 Stop hook 설정 |
| `.codex/hooks/*.ps1` | Claude hook을 Codex에서 실행하기 위한 PowerShell 어댑터 |
| `docs/` | 역할 분리 문서 체계(guide/code/edges/reference/analysis/plan/design) |
| `docs/projects/_example/code/*.edges.md` | **이 템플릿의 핵심** — 연관 엣지·외부 소유 데이터 경계 |

## 시작하기

1. 이 레포를 새 프로젝트 루트에 복사.
2. `docs/FILL-GUIDE.md`를 읽고 순서대로 채운다.
3. `.claude/hooks/check-docs-sync.sh`와 `.codex/hooks/check-docs-sync.ps1`의 코드 확장자 정규식을 프로젝트 언어에 맞춘다.
4. `git init` + 첫 커밋(Stop hook이 git 위에서 작동).
5. Codex에서 프로젝트를 trusted로 열고 `.codex/hooks.json` hook을 승인한다(구체 절차: `AGENTS.md`의 "Codex hook 활성화 절차" — `~/.codex/config.toml` trust 등록 + `/hooks` 개별 승인, `.ps1` 수정 시 재승인 필요). 실행되지 않는 환경에서는 `AGENTS.md`의 수동 체크 절차를 따른다.

## 설계 원칙

- **노드가 아니라 엣지를 적는다** — "기능이 무엇인가"는 AI가 코드로 알지만, "기능이 어떻게 엮이고 무엇이 외부 소유인가"는 매번 재탐색한다. 그걸 `edges.md`에 1회 적어 재설명을 없앤다.
- **강제력의 위계** — 규칙은 두는 곳에 따라 강제력이 다르다: CLAUDE.md/메모리(약함, AI 자발) < 스킬(중간, 호출 필요) < hook(강함, 하네스 강제). "반드시"가 필요한 건 hook으로.
- **빈 칸 있는 골격** — 발명이 아니라 추출. 골격만 주고 구체 내용은 각 프로젝트가 채운다. 안 쓰는 부분은 지운다(YAGNI).

## 출처/영감
- Anthropic — Effective context engineering for AI agents / Effective harnesses for long-running agents
- 패턴 참고: claude-code-showcase, ponytail
