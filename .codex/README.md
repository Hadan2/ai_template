# Codex 프로젝트 어댑터

공통 규칙 원본은 루트 `AGENTS.md`다. `.codex/`에는 Codex에서만 필요한 hook·명령 정책을 둔다.

## Skill 발견

Codex용 skill은 `.agents/skills/*/SKILL.md`에 얇은 래퍼로 노출된다: `plan`·`review`·`update-docs`·`prepare-commit`.
각 래퍼는 절차를 복제하지 않고 같은 이름의 `.claude/skills/*/SKILL.md`를 원본으로 읽어 수행한다.
`$plan`·`$review`·`$update-docs`·`$prepare-commit`로 명시 호출하며, 원본 절차를 바꿀 때는 `.claude/skills/*`만 수정한다.

## 프로젝트 hook 활성화

프로젝트 로컬 `.codex/hooks.json`은 다음 조건을 모두 만족해야 실행된다.

1. 사용자 설정 `~/.codex/config.toml`에서 프로젝트를 trusted로 등록한다.

   ```toml
   [projects."/절대/경로/프로젝트루트"]
   trust_level = "trusted"
   ```

2. Codex CLI의 `/hooks`에서 `finish-check` hook을 검토하고 승인한다.
3. hook 정의가 변경돼 다시 검토 대상으로 표시되면 `/hooks`에서 새 정의를 승인한다.

Hook이 실행되지 않으면 `AGENTS.md`의 "코드 작업 절차" 종료 검사를 수동으로 수행한다.

## 명령 정책

`.codex/rules/safety.rules`는 AI의 `git commit`·`git push` 요청을 차단한다. Codex Rules는 실험적 기능이므로
공통 규칙과 hook을 함께 유지한다.

정책은 다음처럼 점검한다.

```powershell
codex execpolicy check --pretty --rules .codex/rules/safety.rules -- git commit -m test
codex execpolicy check --pretty --rules .codex/rules/safety.rules -- git push origin main
```
