# Codex 프로젝트 어댑터

공통 규칙 원본은 루트 `AGENTS.md`, 절차 원본은 `.agents/skills/`, hook 원본은 `.agents/hooks/`다.
`.codex/`에는 Codex에서만 필요한 hook 등록과 명령 정책을 둔다.

## Skill 발견

Codex는 `.agents/skills/*/SKILL.md`를 직접 읽는다: `plan`·`review`·`update-docs`·`prepare-commit`.
`$plan`·`$review`·`$update-docs`·`$prepare-commit`로 호출한다. 절차를 바꿀 때도 `.agents/skills/*`만 수정한다.

## Stop hook 활성화

`.codex/hooks.json`은 `.agents/hooks/finish-check.mjs`를 호출한다(Node 18+ 필요, 셸 비종속).
Codex는 hook을 세션 cwd에서 실행하므로, command는 상대 경로 대신 `node -e`로 git 루트를 찾아 스크립트를 불러온다.
하위 디렉터리에서 세션을 열어도 동작하고, git 저장소가 아니면 조용히 종료한다.
`$(git rev-parse --show-toplevel)` 같은 셸 문법을 쓰지 않는 이유는 hook을 실행하는 셸(특히 Windows)이 문서화돼 있지 않기 때문이다.
다음 조건을 모두 만족해야 실행된다.

1. `~/.codex/config.toml`에서 hooks 기능을 켠다.

   ```toml
   [features]
   hooks = true
   ```

2. 프로젝트를 trusted로 등록한다.

   ```toml
   [projects."/절대/경로/프로젝트루트"]
   trust_level = "trusted"
   ```

3. Codex CLI의 `/hooks`에서 `finish-check`를 검토하고 승인한다.
   신뢰는 hook 정의의 해시로 기록되므로, 정의가 바뀌면 `/hooks`에서 다시 승인해야 한다.

Hook이 실행되지 않으면 `AGENTS.md`의 "코드 작업 절차" 종료 검사를 수동으로 수행한다.

### 출력 규약 (이 부분이 과거 전달 실패 원인)

Stop hook은 **exit 0 + stdout JSON**으로 돌려줘야 세션에 전달된다.
`finish-check.mjs`는 `{"decision":"block","reason":"..."}`를 출력하며, `reason`이 모델에게 전달되는 텍스트다.
stderr 평문 + exit 2 방식은 하네스마다 처리가 달라 쓰지 않는다.

## 명령 정책

기본 정책에서는 AI가 `git commit`까지 실행하고 `git push`는 사용자가 요청할 때만 한다.
이 규범의 원본은 `AGENTS.md`이며, `.codex/rules/safety.rules`는 기계적 차단이 필요할 때 쓰는 빈 골격이다.

프로젝트에서 막을 명령을 추가했다면 다음처럼 점검한다.

```bash
codex execpolicy check --pretty --rules .codex/rules/safety.rules -- <검사할 명령>
```
