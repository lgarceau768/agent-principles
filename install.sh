#!/usr/bin/env bash
# Install agent-principles and lstack-skills as Agent Skills.
#
#   curl -fsSL https://raw.githubusercontent.com/lgarceau768/agent-principles/main/install.sh | bash
#
# Options (pass after "bash -s --" when piping):
#   --target opencode|claude|both   where to install (default: opencode)
#   --project                       install into ./.opencode/skills (or ./.claude/skills) instead of your home
#   --copy                          copy the skill folders instead of symlinking them
#   --only principles|craft         install one set (default: both)
#   --standing-orders               also add the always-on rules (templates/standing-orders.md) to your agent's global
#                                   instructions file (opencode: AGENTS.md, claude: CLAUDE.md), between markers
#   --uninstall                     remove what this script installed (and the standing-orders block)
#   --list                          show what would be installed, change nothing
#
# Re-run it any time to update: it pulls the checkout and refreshes the links.
set -euo pipefail

REPO_URL="${AGENT_PRINCIPLES_REPO:-https://github.com/lgarceau768/agent-principles.git}"
CHECKOUT="${AGENT_PRINCIPLES_HOME:-${XDG_DATA_HOME:-$HOME/.local/share}/agent-principles}"
TARGET=opencode SCOPE=global MODE=link ONLY=all ACTION=install ORDERS=no

while [ $# -gt 0 ]; do
  case "$1" in
    --target)    TARGET="${2:?--target needs a value}"; shift 2 ;;
    --project)   SCOPE=project; shift ;;
    --copy)      MODE=copy; shift ;;
    --only)      ONLY="${2:?--only needs a value}"; shift 2 ;;
    --standing-orders) ORDERS=yes; shift ;;
    --uninstall) ACTION=uninstall; shift ;;
    --list)      ACTION=list; shift ;;
    -h|--help)   sed -n '2,17p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown option: $1 (try --help)" >&2; exit 2 ;;
  esac
done

case "$TARGET" in opencode|claude|both) ;; *) echo "--target must be opencode, claude or both" >&2; exit 2 ;; esac
case "$ONLY" in all|principles|craft) ;; *) echo "--only must be principles or craft" >&2; exit 2 ;; esac

# Use the checkout this script lives in, otherwise clone or update one.
# Only when running from a real file: piped from stdin there is no file, and the
# current directory is never trusted as a source.
here=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi
if [ -n "$here" ] && [ -d "$here/skills" ] && [ -d "$here/plugins/lstack-skills/skills" ]; then
  SRC="$here"
else
  command -v git >/dev/null || { echo "git is required to fetch the skills" >&2; exit 1; }
  if [ -d "$CHECKOUT/.git" ]; then
    git -C "$CHECKOUT" pull --ff-only --quiet
  else
    git clone --depth 1 --quiet "$REPO_URL" "$CHECKOUT"
  fi
  SRC="$CHECKOUT"
fi

sources=()
[ "$ONLY" != craft ]      && sources+=("$SRC/skills")
[ "$ONLY" != principles ] && sources+=("$SRC/plugins/lstack-skills/skills")

dests=()
if [ "$SCOPE" = project ]; then
  [ "$TARGET" != claude ]   && dests+=("$PWD/.opencode/skills")
  [ "$TARGET" != opencode ] && dests+=("$PWD/.claude/skills")
else
  [ "$TARGET" != claude ]   && dests+=("${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills")
  [ "$TARGET" != opencode ] && dests+=("$HOME/.claude/skills")
fi

# A skill is a directory holding SKILL.md.
skills=()
for s in "${sources[@]}"; do
  for d in "$s"/*/; do [ -f "$d/SKILL.md" ] && skills+=("${d%/}"); done
done

if [ "$ACTION" = list ]; then
  printf '%s\n' "${skills[@]}" | sed "s|^$SRC/||"
  echo "-> ${dests[*]}"
  exit 0
fi

# Instruction files that get the standing-orders block.
files=()
if [ "$SCOPE" = project ]; then
  [ "$TARGET" != claude ]   && files+=("$PWD/AGENTS.md")
  [ "$TARGET" != opencode ] && files+=("$PWD/CLAUDE.md")
else
  [ "$TARGET" != claude ]   && files+=("${XDG_CONFIG_HOME:-$HOME/.config}/opencode/AGENTS.md")
  [ "$TARGET" != opencode ] && files+=("$HOME/.claude/CLAUDE.md")
fi
BEGIN="<!-- agent-principles:begin -->" END="<!-- agent-principles:end -->"

# Write stdin over $1 through an exclusively created temp file, never over a symlink.
replace_file() {
  local f="$1" tmp
  if [ -L "$f" ]; then echo "refusing to write through symlink: $f" >&2; cat >/dev/null; return 1; fi
  tmp="$(mktemp "$(dirname "$f")/.agent-principles.XXXXXX")"
  cat > "$tmp" && mv -f "$tmp" "$f"
}

strip_block() { # print file $1 without the marked block
  awk -v b="$BEGIN" -v e="$END" '$0==b{skip=1} !skip{print} $0==e{skip=0}' "$1"
}

n=0
for dest in "${dests[@]}"; do
  if [ "$ACTION" = install ]; then mkdir -p "$dest"; fi
  for skill in "${skills[@]}"; do
    name="$(basename "$skill")"
    target="$dest/$name"
    if [ "$ACTION" = uninstall ]; then
      if [ -L "$target" ] || [ -d "$target" ]; then rm -rf "$target"; n=$((n + 1)); fi
      continue
    fi
    rm -rf "$target"
    if [ "$MODE" = link ]; then ln -s "$skill" "$target"; else cp -R "$skill" "$target"; fi
    n=$((n + 1))
  done
  echo "$ACTION: $dest"
done

if [ "$ACTION" = uninstall ] || [ "$ORDERS" = yes ]; then
  for f in "${files[@]}"; do
    [ -f "$f" ] || { [ "$ACTION" = install ] || continue; }
    if [ "$ACTION" = uninstall ]; then
      grep -qF "$BEGIN" "$f" && { strip_block "$f" | replace_file "$f"; echo "removed standing orders: $f"; }
    else
      mkdir -p "$(dirname "$f")"; touch "$f"
      { strip_block "$f"; echo "$BEGIN"; cat "$SRC/templates/standing-orders.md"; echo "$END"; } | replace_file "$f"
      echo "standing orders: $f"
    fi
  done
fi

if [ "$ACTION" = install ]; then
  echo "done: $n skill links ($MODE) from $SRC"
  echo "restart your agent, then ask it: \"which skills do you have loaded?\""
else
  echo "removed $n skills"
fi
