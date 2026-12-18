# Options swing-trading routine (local)

A local `launchd` job on this Mac runs the `swing-trader` skill (`.claude/skills/swing-trader/SKILL.md`) through the
local `claude` CLI, three times every weekday (ET):

- **09:35, full run.** Reads the market with Tauric data, scans the watchlist, and buys the best 1-4 week long call or
  long put that passes the entry bar, in the Robinhood Agentic account. Also manages open positions.
- **12:30 and 15:30, position checks.** Close anything that hit its stop, time limit or expiration limit, and make sure
  every open position has its take-profit order resting. No research and no new entries. A check that finds nothing to
  do writes nothing and sends no email.

If the morning run fails (for example a Claude usage limit), the 12:30 slot does the full run instead.
All limits are in `trading/rules.yaml`. Each run that does something commits and pushes its journal to `origin`.

## Files

- `trading/rules.yaml`: risk limits, watchlist and `mode` (`paper` / `live`).
- `trading/positions.json`: the plan for every open trade (contract, entry, stop, target) and the closed-trade record.
- `trading/run-local.sh`: local runner script invoked by `launchd` (or run manually).
- `trading/install-schedule.sh`: installs, checks, triggers, or removes the macOS `launchd` weekday schedule.
- `trading/launchd/com.tradingagents.swing-trader.plist`: `launchd` agent template (Mon–Fri 9:35, 12:30 and 15:30 local time).
- `trading/journal/`: one entry per run.
- `trading/research/`: the TradingAgents research behind each run.
- `trading/logs/`: local run logs (gitignored via `*.log`).
- `trading/research.sh`: alternative headless TradingAgents CLI script (not used by default; reads `TAURIC_API_KEY` from `.env` or the environment).

## Running locally

```bash
# Run once manually right now (set FORCE_RUN=1 to run on a weekend)
./trading/run-local.sh           # picks full or manage by time of day
./trading/run-local.sh full
./trading/run-local.sh manage

# Manage the macOS weekday schedule
./trading/install-schedule.sh install
./trading/install-schedule.sh status
./trading/install-schedule.sh run-now
./trading/install-schedule.sh uninstall
```

### Environment overrides

Optional variables can be exported or placed in `.env` at the repo root:

- `CLAUDE_MODEL`: model to pass to `claude --model` (defaults to your Claude Code default).
- `CLAUDE_PERMISSION_MODE`: permission mode for unattended runs (default: `bypassPermissions`).
- `FORCE_RUN=1`: allow running on Saturday/Sunday.
- `TAURIC_API_KEY`: required only if using the standalone `trading/research.sh` script.
- `NOTIFY_EMAIL`: address for the daily summary email. Step 6 of the skill sends it through the Gmail connector.
  If a run crashes or a full run writes no journal, `run-local.sh` sends a "RUN FAILED" email, or a desktop
  notification when the email cannot be sent. Keep this in `.env` (gitignored), because the repo is public.

Only this local `launchd` job runs the routine. The cloud routine "Robinhood swing trader (daily)" was disabled on
2026-12-14 because it duplicated the local run.

Research only, not financial advice. TradingAgents itself places no trades; orders go through the Robinhood connector.

Cost: Claude's reasoning runs on your Claude plan. Tauric's free tier covers the data (1 data credit per call,
3,000 a day); the optional deep research run uses about 1,800 of the 7,000 daily AI credits.
