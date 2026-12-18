#!/usr/bin/env bash
# Installs, checks, triggers, or removes the macOS launchd schedule for swing-trader.
set -euo pipefail

LABEL="com.tradingagents.swing-trader"
REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TEMPLATE="$REPO_DIR/trading/launchd/$LABEL.plist"
TARGET_DIR="$HOME/Library/LaunchAgents"
TARGET="$TARGET_DIR/$LABEL.plist"
DOMAIN="gui/$(id -u)"

cmd="${1:-install}"

case "$cmd" in
  install)
    mkdir -p "$TARGET_DIR" "$REPO_DIR/trading/logs"
    chmod +x "$REPO_DIR/trading/run-local.sh" "$REPO_DIR/trading/install-schedule.sh"

    sed -e "s|__REPO_DIR__|$REPO_DIR|g" -e "s|__HOME__|$HOME|g" "$TEMPLATE" >"$TARGET"
    plutil -lint "$TARGET" >/dev/null

    launchctl bootout "$DOMAIN/$LABEL" 2>/dev/null || true
    launchctl bootstrap "$DOMAIN" "$TARGET"
    echo "Installed and loaded $LABEL ($TARGET)."
    echo "Schedule: Mon–Fri at 09:35 (full run), 12:30 and 15:30 (position checks), local time."
    ;;
  uninstall)
    launchctl bootout "$DOMAIN/$LABEL" 2>/dev/null || true
    rm -f "$TARGET"
    echo "Uninstalled $LABEL."
    ;;
  status)
    launchctl print "$DOMAIN/$LABEL"
    ;;
  run-now)
    launchctl kickstart -k "$DOMAIN/$LABEL"
    echo "Triggered $LABEL. Tail logs at: $REPO_DIR/trading/logs/"
    ;;
  *)
    echo "Usage: $0 [install|uninstall|status|run-now]" >&2
    exit 1
    ;;
esac
