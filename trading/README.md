# Daily swing-trading routine

A Claude Code cloud routine runs every weekday morning on this repo. It loads the `swing-trader` skill
(`.claude/skills/swing-trader/SKILL.md`), researches the market with the TradingAgents CLI (`trading/research.sh`),
and manages the Robinhood Agentic account through the Robinhood connector within `trading/rules.yaml`.

- `trading/rules.yaml`: risk limits and `mode` (paper / live).
- `trading/journal/`: one entry per run.
- `trading/research/`: the TradingAgents answers behind each run.

Research only, not financial advice. TradingAgents itself places no trades; orders go through the Robinhood connector.
