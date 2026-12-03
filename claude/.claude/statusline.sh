#!/bin/sh
# Claude Code status line, mirrors the starship prompt:
#   hostname dir [branch status]  |  ctx %  |  model

input=$(cat)

cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // ""')
model=$(echo "$input" | jq -r '.model.display_name // ""')
used=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

host=$(hostname -s)
# starship-style ~ substitution
case "$cwd" in
  "$HOME"*) dir="~${cwd#"$HOME"}" ;;
  *) dir="$cwd" ;;
esac

git_part=""
if branch=$(git -C "$cwd" --no-optional-locks symbolic-ref --short -q HEAD 2>/dev/null || git -C "$cwd" --no-optional-locks rev-parse --short HEAD 2>/dev/null); then
  st=""
  porcelain=$(git -C "$cwd" --no-optional-locks status --porcelain 2>/dev/null)
  echo "$porcelain" | grep -q '^[MADRC]'  && st="$st staged"
  echo "$porcelain" | grep -q '^.[MD]'    && st="$st mod"
  echo "$porcelain" | grep -q '^??'       && st="$st new"
  echo "$porcelain" | grep -qE '^(UU|AA|DD|AU|UA|DU|UD)' && st="$st CONFLICT"
  # Unpushed commits: local-only comparison against the upstream ref, no fetch.
  # Silent when the branch has no upstream.
  ahead=$(git -C "$cwd" --no-optional-locks rev-list --count '@{u}..HEAD' 2>/dev/null)
  [ -n "$ahead" ] && [ "$ahead" -gt 0 ] && st="$st ↑$ahead"
  git_part=$(printf ' \033[1;37m[\033[1;33m%s\033[1;31m%s\033[1;37m]\033[0m' "$branch" "$st")
fi

# Context %: green < 50, yellow < 80, red >= 80
ctx=""
if [ -n "$used" ]; then
  pct=$(printf '%.0f' "$used")
  if [ "$pct" -ge 80 ]; then color='1;31'
  elif [ "$pct" -ge 50 ]; then color='33'
  else color='32'
  fi
  ctx=$(printf '  \033[2m|\033[0m  \033[%smctx %s%%\033[0m' "$color" "$pct")
fi

printf '\033[1;32m%s\033[0m \033[36m%s\033[0m%s%s\033[2m  |  %s\033[0m\n' "$host" "$dir" "$git_part" "$ctx" "$model"
