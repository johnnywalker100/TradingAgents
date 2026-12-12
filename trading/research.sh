#!/usr/bin/env bash
# Runs the TradingAgents research for today's trading run and saves each answer as Markdown.
set -uo pipefail
cd "$(dirname "$0")/.."

export TRADINGAGENTS_NO_UPDATE_CHECK=1
export TRADINGAGENTS_SYNC=off
MODEL="${TRADINGAGENTS_MODEL:-}"

# Load local .env if present (e.g. TAURIC_API_KEY, TRADINGAGENTS_MODEL).
if [ -f .env ]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
fi

if ! command -v tradingagents >/dev/null 2>&1; then
  npm i -g @tauric/tradingagents@1.0.2 >/dev/null 2>&1 || { echo "install failed"; exit 1; }
fi
# Set TRADINGAGENTS_DISABLED=1 to skip the CLI entirely.
if [ -n "${TRADINGAGENTS_DISABLED:-}" ]; then
  echo "TradingAgents disabled for this environment." >&2
  exit 2
fi
if [ -z "${TAURIC_API_KEY:-}" ]; then
  echo "TAURIC_API_KEY is not set. Export it or add it to .env in the repo root." >&2
  exit 1
fi

DAY="$(TZ=America/New_York date +%F)"
OUT="trading/research/$DAY"
mkdir -p "$OUT"

WATCH="$(grep -E '^\s*-\s+[A-Z.]+\s*$' trading/rules.yaml | sed -E 's/^\s*-\s+//' | tr -d ' ' | paste -sd, -)"
HELD="${HELD_SYMBOLS:-none}"

ask() { # name, question
  local args=(-p "$2" --limit question.time=15m)
  [ -n "$MODEL" ] && args+=(--model "$MODEL")
  tradingagents "${args[@]}" >"$OUT/$1.md" 2>"$OUT/$1.log"
  local code=$?
  echo "$1: exit $code"
  [ $code -eq 0 ] || FAILED=1
  return 0
}

ask 01-market "Market brief and macro read for $DAY: what moved in the latest session and why, the rates and macro backdrop, and a one-line verdict: is the tape risk-on, neutral, or risk-off for opening new 1-4 week long swing trades in US stocks today?"

if [ "$HELD" != "none" ]; then
  ask 02-positions "For each of these held positions: $HELD. Give a technical analysis (trend, momentum, key support/resistance) and any material news from the last 5 days. For each, say whether the swing-long thesis still holds, and the price level that would invalidate it."
fi

ask 03-candidates "From this watchlist: $WATCH. Rank at most 3 names that are the best long swing-trade setups (1-4 week horizon) as of $DAY, using trend, momentum, relative strength vs SPY, upcoming earnings or events in the next 2 weeks, and recent news. For each: rating (strong buy / buy / hold / avoid), entry zone, invalidation (stop) level, target, catalyst, and the main risk. Say 'no setups' if none qualify. Exclude any name with earnings in the next 5 trading days."
echo "saved to $OUT"
[ "${FAILED:-0}" -eq 0 ] || exit 1
