#!/usr/bin/env bash
# Install the LiFE Writing skills into the skill folders of one or more AI agents.
#
#   ./install.sh                      install for every agent found on this machine
#   ./install.sh codex antigravity    install for the agents you name
#   ./install.sh all                  install for every agent in the list below
#   ./install.sh --link codex         symlink instead of copy (stays in sync with git pull)
#   ./install.sh --uninstall codex    remove the life-* skills from those agents
#   ./install.sh --list               show the agents and their skill folders
#
# Only folders named life-* are created or removed. Nothing else is touched.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/skills"

# agent | skill folder | folder whose presence means the agent is installed
AGENTS="
claude|$HOME/.claude/skills|$HOME/.claude
codex|$HOME/.agents/skills|$HOME/.codex
antigravity|$HOME/.gemini/config/skills|$HOME/.gemini/antigravity
gemini|$HOME/.agents/skills|$HOME/.gemini
cursor|$HOME/.cursor/skills|$HOME/.cursor
copilot|$HOME/.copilot/skills|$HOME/.copilot
opencode|$HOME/.config/opencode/skills|$HOME/.config/opencode
windsurf|$HOME/.codeium/windsurf/skills|$HOME/.codeium/windsurf
trae|$HOME/.trae/skills|$HOME/.trae
trae-cn|$HOME/.trae-cn/skills|$HOME/.trae-cn
qwen|$HOME/.qwen/skills|$HOME/.qwen
kiro|$HOME/.kiro/skills|$HOME/.kiro
qoder|$HOME/.qoder/skills|$HOME/.qoder
codebuddy|$HOME/.codebuddy/skills|$HOME/.codebuddy
universal|$HOME/.agents/skills|
"

mode=copy
wanted=()
for arg in "$@"; do
  case "$arg" in
    --link) mode=link ;;
    --uninstall) mode=uninstall ;;
    --list)
      printf '%-12s %s\n' AGENT "SKILL FOLDER"
      echo "$AGENTS" | while IFS='|' read -r name dir _; do
        [ -n "$name" ] && printf '%-12s %s\n' "$name" "$dir"
      done
      exit 0 ;;
    -h|--help) sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    -*) echo "Unknown option: $arg" >&2; exit 1 ;;
    *) wanted+=("$arg") ;;
  esac
done

# Pick the agents.
targets=()
while IFS='|' read -r name dir marker; do
  [ -z "$name" ] && continue
  if [ ${#wanted[@]} -eq 0 ]; then
    [ -n "$marker" ] && [ -d "$marker" ] && targets+=("$name|$dir")
  else
    for w in "${wanted[@]}"; do
      if [ "$w" = all ] || [ "$w" = "$name" ]; then targets+=("$name|$dir"); fi
    done
  fi
done <<< "$AGENTS"

if [ ${#wanted[@]} -gt 0 ]; then
  for w in "${wanted[@]}"; do
    [ "$w" = all ] && continue
    echo "$AGENTS" | grep -q "^$w|" || { echo "Unknown agent: $w (see --list)" >&2; exit 1; }
  done
fi

if [ ${#targets[@]} -eq 0 ]; then
  echo "No supported agent found. Name one, for example: ./install.sh codex   (see --list)"
  exit 1
fi

# Several agents can share one folder (codex and universal). Handle each folder once.
done_dirs=" "
for t in "${targets[@]}"; do
  name="${t%%|*}"; dir="${t#*|}"
  case "$done_dirs" in *" $dir "*) echo "• $name: same folder as above ($dir)"; continue ;; esac
  done_dirs="$done_dirs$dir "

  if [ "$mode" = uninstall ]; then
    n=0
    for d in "$dir"/life-*; do
      [ -e "$d" ] || [ -L "$d" ] || continue
      if [ -L "$d" ]; then rm "$d"; else rm -rf "$d"; fi
      n=$((n + 1))
    done
    echo "• $name: removed $n skill(s) from $dir"
    continue
  fi

  mkdir -p "$dir"
  for s in "$SRC"/life-*/; do
    s="${s%/}"; dest="$dir/$(basename "$s")"
    # Never delete through a link, and never copy a folder onto itself.
    if [ -L "$dest" ]; then rm "$dest";
    elif [ -e "$dest" ]; then
      if [ "$(cd "$dest" && pwd -P)" = "$(cd "$s" && pwd -P)" ]; then continue; fi
      rm -rf "$dest"
    fi
    if [ "$mode" = link ]; then ln -s "$s" "$dest"
    else cp -R "$s" "$dest" && rm -rf "$dest/evals"   # test cases are not needed at run time
    fi
  done
  echo "• $name: installed $(ls -d "$SRC"/life-*/ | wc -l | tr -d ' ') skills in $dir ($mode)"
done

[ "$mode" != uninstall ] && echo "Done. Restart the agent so it picks up the new skills."
exit 0
