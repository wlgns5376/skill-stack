#!/bin/bash
# skills/ 아래의 스킬을 ~/.claude/skills에 링크한다. 이름을 주면 그것만 한다: ./install.sh backlog
set -euo pipefail
root="$(cd "$(dirname "$0")" && pwd)"
dest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
mkdir -p "$dest"
[ $# -gt 0 ] || set -- $(ls "$root/skills")
for name in "$@"; do
  src="$root/skills/$name"; to="$dest/$name"
  [ -f "$src/SKILL.md" ] || { echo "없는 스킬: $name" >&2; exit 1; }
  if [ -e "$to" ] && [ ! -L "$to" ]; then echo "건너뜀: $to 에 이미 다른 폴더가 있습니다" >&2; continue; fi
  ln -sfn "$src" "$to"; echo "설치: $name"
done
