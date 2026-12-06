# Daily swing-trading routine

A Claude Code cloud routine runs every weekday morning on this repo. It loads the `swing-trader` skill
(`.claude/skills/swing-trader/SKILL.md`), researches the market with the Tauric connector's data, following TradingAgents' research methods in `specs/skills/`,
and manages the Robinhood Agentic account through the Robinhood connector within `trading/rules.yaml`.

- `trading/rules.yaml`: risk limits and `mode` (paper / live).
- `trading/journal/`: one entry per run.
- `trading/research/`: the TradingAgents answers behind each run.

Research only, not financial advice. TradingAgents itself places no trades; orders go through the Robinhood connector.

`trading/research.sh` runs the full TradingAgents CLI instead. It is not used by default, because it needs a Tauric API key and spends Tauric's small daily AI allowance.
