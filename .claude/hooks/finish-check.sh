#!/usr/bin/env bash
# Stop hook: 종료 전에 문서 동기화 검토와 커밋 메시지 제안을 순서대로 리마인드한다.
# 실제 의미 판단과 작성은 update-docs / prepare-commit skill이 담당한다.
# 같은 변경 집합에는 각 신호를 한 번만 보낸다.

set -uo pipefail

# 프로젝트별 코드 확장자. 적용 프로젝트 언어에 맞게 줄인다.
CODE_EXT='\.(c|cc|cpp|h|hpp|cs|java|kt|go|rs|py|rb|js|jsx|ts|tsx|swift|m|mm|php|scala|xaml)$'

input="$(cat 2>/dev/null || true)"

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  exit 0
fi

toplevel="$(git rev-parse --show-toplevel 2>/dev/null || true)"
[ -n "$toplevel" ] && cd "$toplevel"

status="$(git status --porcelain 2>/dev/null)"
[ -z "$status" ] && exit 0

changed_files="$(printf '%s\n' "$status" | sed 's/^...//')"
code_changed="$(printf '%s\n' "$changed_files" | grep -E "$CODE_EXT" || true)"
docs_changed="$(printf '%s\n' "$changed_files" | grep -E '(^|/)docs/' || true)"

signature_for() {
  while IFS= read -r line; do
    [ -z "$line" ] && continue
    file="${line:3}"
    hash="$(git hash-object -- "$file" 2>/dev/null || echo missing)"
    printf '%s:%s\n' "$line" "$hash"
  done | git hash-object --stdin 2>/dev/null
}

cache_dir="$toplevel/.claude/.cache"
mkdir -p "$cache_dir" 2>/dev/null || true

need_docs=0
need_commit=0

if [ -n "$code_changed" ] && [ -z "$docs_changed" ]; then
  docs_sig="$(printf '%s\n' "$status" | grep -E "$CODE_EXT" | signature_for)"
  docs_stamp="$cache_dir/finish-docs.stamp"
  if [ ! -f "$docs_stamp" ] || [ "$(cat "$docs_stamp" 2>/dev/null)" != "$docs_sig" ]; then
    printf '%s' "$docs_sig" > "$docs_stamp" 2>/dev/null || true
    need_docs=1
  fi
fi

commit_sig="$(printf '%s\n' "$status" | signature_for)"
commit_stamp="$cache_dir/finish-commit.stamp"
if [ ! -f "$commit_stamp" ] || [ "$(cat "$commit_stamp" 2>/dev/null)" != "$commit_sig" ]; then
  printf '%s' "$commit_sig" > "$commit_stamp" 2>/dev/null || true
  need_commit=1
fi

[ "$need_docs" -eq 0 ] && [ "$need_commit" -eq 0 ] && exit 0

{
  echo "[finish-check] 작업 종료 전 완료 절차를 확인하세요."
  if [ "$need_docs" -eq 1 ]; then
    echo ""
    echo "1) 코드가 변경됐으나 docs/ 변경이 없습니다. /update-docs로 문서 갱신 필요 여부를 판단하세요."
    echo "   변경된 코드 파일:"
    printf '%s\n' "$code_changed" | sed 's/^/   - /'
    echo "   불필요하면 사유를 한 줄로 보고하세요."
  fi
  if [ "$need_commit" -eq 1 ]; then
    echo ""
    echo "2) 작업이 일단락됐다면 /prepare-commit으로 이번 작업분의 커밋 메시지만 제안하세요."
    echo "   git commit과 git push는 실행하지 마세요."
  fi
  echo ""
  echo "위 순서대로 처리한 뒤 종료하세요. 같은 변경 집합에는 각 신호가 한 번만 표시됩니다."
} >&2
exit 2
