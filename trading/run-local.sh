#!/usr/bin/env bash
# Runs the daily swing-trader skill locally via the Claude Code CLI.
set -euo pipefail

export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:${PATH:-}"

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_DIR"

if [ -f .env ]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
fi

DAY="$(TZ=America/New_York date +%F)"
DOW="$(TZ=America/New_York date +%u)" # 1=Mon .. 7=Sun

if [ "${FORCE_RUN:-0}" != "1" ] && [ "$DOW" -ge 6 ]; then
  echo "[$DAY] Weekend (day=$DOW); skipping. Set FORCE_RUN=1 to override."
  exit 0
fi

LOG_DIR="$REPO_DIR/trading/logs"
mkdir -p "$LOG_DIR"
LOG_FILE="$LOG_DIR/$DAY.log"

LOCK_DIR="/tmp/tradingagents-swing-trader.lock"
if ! mkdir "$LOCK_DIR" 2>/dev/null; then
  if [ -f "$LOCK_DIR/pid" ] && ! kill -0 "$(cat "$LOCK_DIR/pid" 2>/dev/null || echo 0)" 2>/dev/null; then
    rm -rf "$LOCK_DIR"
    mkdir "$LOCK_DIR"
  else
    echo "[$DAY] Another swing-trader run is already in progress ($LOCK_DIR). Exiting." | tee -a "$LOG_FILE"
    exit 0
  fi
fi
echo "$$" >"$LOCK_DIR/pid"
trap 'rm -rf "$LOCK_DIR"' EXIT

if ! command -v claude >/dev/null 2>&1; then
  echo "[$DAY] Error: 'claude' CLI not found in PATH ($PATH)." | tee -a "$LOG_FILE" >&2
  exit 1
fi

{
  echo "============================================================"
  echo "Starting local swing-trader run for $DAY at $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "Repo: $REPO_DIR"

  if git diff --quiet && git diff --cached --quiet; then
    git pull --ff-only origin main || echo "Warning: git pull failed; continuing with local HEAD."
  else
    echo "Working tree has local changes; skipping git pull."
  fi

  PROMPT="Run the swing-trader skill (.claude/skills/swing-trader/SKILL.md) for today ($DAY)."
  CLAUDE_ARGS=(
    -p "$PROMPT"
    --permission-mode "${CLAUDE_PERMISSION_MODE:-bypassPermissions}"
  )
  if [ -n "${CLAUDE_MODEL:-}" ]; then
    CLAUDE_ARGS+=(--model "$CLAUDE_MODEL")
  fi

  if command -v caffeinate >/dev/null 2>&1; then
    caffeinate -i claude "${CLAUDE_ARGS[@]}"
  else
    claude "${CLAUDE_ARGS[@]}"
  fi

  echo "Finished local swing-trader run for $DAY at $(date -u +%Y-%m-%dT%H:%M:%SZ)"
} 2>&1 | tee -a "$LOG_FILE"
