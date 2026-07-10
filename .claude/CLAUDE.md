# {{PROJECT_NAME}} — Claude Code 어댑터

@../AGENTS.md

## Claude Code 전용 규칙

- 공통 행동·코딩·검증 규칙의 원본은 루트 `AGENTS.md`다. 이 파일에 공통 규칙을 중복하지 않는다.
- Claude 전용 skill은 `.claude/skills/*/SKILL.md`에서 로드한다.
- Claude hook 설정은 `.claude/settings.json`, 실행 스크립트는 `.claude/hooks/`에서 관리한다.
- `/memory`로 현재 로드된 `CLAUDE.md`·rules·memory를 확인할 수 있다.
- Stop hook이 실행되지 않는 환경에서는 `AGENTS.md`의 종료 절차를 수동으로 수행한다.
