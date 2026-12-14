# Daily swing-trading routine (local)

A local scheduled job runs every weekday morning at 9:35 AM ET on this Mac via `launchd` and the local `claude` CLI.
It loads the `swing-trader` skill (`.claude/skills/swing-trader/SKILL.md`), researches the market the TradingAgents way
through the Tauric connector (daily AI research reports and theses for every watchlist name, the four specialist agents
in `specs/agents/` working in parallel, a bull/bear debate with a pre-mortem, and one full Tauric deep research run on
the final pick before any buy), and manages the Robinhood Agentic account through the Robinhood connector within
`trading/rules.yaml`. Each run commits and pushes its journal and research files to `origin`.

## Files

- `trading/rules.yaml`: risk limits and `mode` (`paper` / `live`).
- `trading/run-local.sh`: local runner script invoked by `launchd` (or run manually).
- `trading/install-schedule.sh`: installs, checks, triggers, or removes the macOS `launchd` weekday schedule.
- `trading/launchd/com.tradingagents.swing-trader.plist`: `launchd` agent template (Mon–Fri 9:35 AM local time).
- `trading/journal/`: one entry per run.
- `trading/research/`: the TradingAgents research behind each run.
- `trading/logs/`: local run logs (gitignored via `*.log`).
- `trading/research.sh`: alternative headless TradingAgents CLI script (not used by default; reads `TAURIC_API_KEY` from `.env` or the environment).

## Running locally

```bash
# Run once manually right now (set FORCE_RUN=1 to run on a weekend)
./trading/run-local.sh

# Manage the macOS weekday schedule (9:35 AM Mon–Fri)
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
  If a run crashes or writes no journal, `run-local.sh` sends a "RUN FAILED" alert instead. Keep this in `.env`
  (gitignored), because the repo is public.

Only this local `launchd` job runs the routine. The cloud routine "Robinhood swing trader (daily)" was disabled on
2026-12-14 because it duplicated the local run.

Research only, not financial advice. TradingAgents itself places no trades; orders go through the Robinhood connector.

Cost: Claude's reasoning runs on your Claude plan. On Tauric's free tier, reports and data cost 1 data credit each
(3,000/day) and each deep research run is charged about 1,800 of the 7,000 daily AI credits (up to two a day).
