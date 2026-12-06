# Daily swing-trading routine

A Claude Code cloud routine runs every weekday morning on this repo. It loads the `swing-trader` skill
(`.claude/skills/swing-trader/SKILL.md`), researches the market the TradingAgents way through the Tauric connector:
Tauric's daily AI research reports and theses for every watchlist name, the four specialist agents in `specs/agents/`
(equity, macro, quant, risk) working in parallel, a bull/bear debate with a pre-mortem, and one full Tauric deep research
run on the final pick before any buy. It then
and manages the Robinhood Agentic account through the Robinhood connector within `trading/rules.yaml`.

- `trading/rules.yaml`: risk limits and `mode` (paper / live).
- `trading/journal/`: one entry per run.
- `trading/research/`: the TradingAgents answers behind each run.

Research only, not financial advice. TradingAgents itself places no trades; orders go through the Robinhood connector.

Cost: Claude's reasoning runs on the Claude plan. On Tauric's free tier, reports and data cost 1 data credit each
(3,000/day) and each deep research run is charged about 1,800 of the 7,000 daily AI credits (up to two a day).

`trading/research.sh` runs the TradingAgents CLI headless; it is an alternative, not used by default.
