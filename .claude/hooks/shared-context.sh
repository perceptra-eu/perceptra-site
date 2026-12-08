#!/usr/bin/env bash
# SessionStart hook: prints the shared Perceptra context, kept in
# perceptra-eu/perceptra-platform under context/ (see AGENTS.md).
#
# perceptra-platform is expected next to this repository's main checkout
# (for example ~/Developer/perceptra/perceptra-app and
# ~/Developer/perceptra/perceptra-platform); worktrees resolve to the main
# checkout's folder. Set PERCEPTRA_PLATFORM_DIR to use another place.

set -u

root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
dir="${PERCEPTRA_PLATFORM_DIR:-}"
if [ -z "$dir" ]; then
  common="$(git -C "$root" rev-parse --path-format=absolute --git-common-dir 2>/dev/null || true)"
  if [ -n "$common" ]; then
    parent="$(dirname "$(dirname "$common")")"
  else
    parent="$(dirname "$root")"
  fi
  dir="$parent/perceptra-platform"
fi

if [ -x "$dir/tools/context/session-start.sh" ]; then
  exec "$dir/tools/context/session-start.sh" "$dir"
fi

# The checkout exists but predates the script, or is on another branch:
# run the published script from origin/main (fetched once, 5 seconds at most).
if git -C "$dir" rev-parse --git-dir >/dev/null 2>&1; then
  script="$(git -C "$dir" show origin/main:tools/context/session-start.sh 2>/dev/null || true)"
  if [ -z "$script" ]; then
    git -C "$dir" fetch --quiet origin main >/dev/null 2>&1 &
    pid=$!
    tries=0
    while kill -0 "$pid" 2>/dev/null && [ "$tries" -lt 25 ]; do
      sleep 0.2
      tries=$((tries + 1))
    done
    kill "$pid" 2>/dev/null || true
    wait "$pid" 2>/dev/null || true
    script="$(git -C "$dir" show origin/main:tools/context/session-start.sh 2>/dev/null || true)"
  fi
  if [ -n "$script" ]; then
    exec bash -c "$script" session-start.sh "$dir"
  fi
fi

echo "Contesto condiviso Perceptra non trovato: manca $dir/tools/context/session-start.sh."
echo "Il contesto comune del progetto vive in perceptra-eu/perceptra-platform (privato), cartella context/."
echo "Clonalo nella stessa cartella di questo repository (git clone https://github.com/perceptra-eu/perceptra-platform.git \"$dir\"), aggiornalo con git pull, oppure imposta PERCEPTRA_PLATFORM_DIR."
exit 0
