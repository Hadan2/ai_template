---
name: prepare-commit
description: |
  미커밋 변경에서 이번 작업분만 골라 커밋 단위를 판단하고, 저장소 규약에 맞는 커밋 메시지를 작성해 커밋한다.
  push는 사용자가 요청할 때만 한다.
  트리거: /prepare-commit, "커밋 메시지", "커밋 제안", 작업 종료 시 커밋 메시지 준비 요청.
---

# prepare-commit

절차 원본은 `.agents/skills/prepare-commit/SKILL.md`다.

1. 그 파일을 끝까지 읽는다.
2. 절차를 그대로 수행하고, 이번 작업에서 자신이 수정한 변경만 대상으로 한다.
3. 커밋 대상과 메시지를 보고한 뒤 `git commit`을 실행한다. `git push`는 사용자가 요청할 때만 한다.
4. 절차가 바뀌면 원본만 고친다. 이 파일에는 절차를 복제하지 않는다.
