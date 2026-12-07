# 03 Trader and risk manager decisions, 2026-12-07 (mode: paper)

Horizon for every rating: 1-4 weeks. Five-tier scale: Buy / Overweight / Hold / Underweight / Sell.

## Gates (rules.yaml + skill step 4)
| Gate | Status |
|---|---|
| Market open | Yes, regular session (Robinhood quotes live, 14:59Z) |
| Research succeeded | Yes: Tauric reports and theses for 13 names, 4 specialists, debate, deep run complete |
| Deep run on best candidate | XLV: complete, stance **neutral** (not negative), but it calls reward/risk at 185.5 "modest" |
| Macro read | **risk-off** (01-market.md): fails the "not clearly risk-off" gate for new entries |
| Open positions < 4 | 0 open |
| Daily loss < $75 | n/a (account value $0) |
| Settled cash covers order | **No: Agentic account cash and buying power $0.00** (Robinhood get_portfolio, 14:59Z) |

Two gates fail on their own: risk-off macro and no settled cash. **No new entries today.**

## Holdings
None (Robinhood get_equity_positions: empty; open orders: none). Portfolio review n/a.

## Shortlisted names
| Symbol | Rating | Last (14:59Z) | Entry zone | Stop (invalidation) | Target | Size under rules | Deciding evidence | Risk that changes the view |
|---|---|---:|---|---|---|---|---|---|
| XLV | **Hold / watch** | 186.03 | limit ~184 (183-185) on a pullback, after CPI on 12-10 | daily close < 179.9 (-2.2% from 184) | 190.2, then 192.3 | 1 share (~$184, <= $250) | Strongest trend and lowest beta in the sweep, fits the defensive regime. But the price sits at resistance (R/R 0.6-0.9 at 186), Tauric deep run is only neutral, and macro is risk-off with FOMC/CPI inside 3 sessions | A UNH/Medicare Advantage policy shock; rotation back to tech after a benign Fed/CPI |
| SHOP | **Hold / watch** (do not chase) | 155.84 (+10.0%) | limit 146-150 after CPI on 12-10 | <= 7% below fill (>= 137.7 from 148); gap-fill close < 141.67 is the early warning | 162, then 165-168 | 1 share (~$148), half size | Tauric 12m positive and BFCM +24% catalyst, but the gap runs into the 50-day/11-04 high, R/R 0.3 at today's price, beta 1.8, 7% stop hit 66% of the time historically | A hawkish FOMC or core CPI >= 0.4% hitting high-multiple growth |

## Rest of the watchlist (from 02-sweep.md)
SPY, IWM, XLF, XLE, AAPL: Hold, with neutral setups. QQQ, XLK, MSFT: Hold, weak setups below their averages (MSFT RSI 27 on its
200-day, positive Tauric view, so watch for a base). NVDA: **Underweight / avoid**: governance and filing overhang, -6.9% today,
34pp behind SPY over 3 months.

## Decision
**No setups qualify for entry today.** In paper mode, no order would have been placed even with a funded account. Next run:
re-check after the 12-09 FOMC and 12-10 CPI, with XLV near 184 and SHOP at 146-150 as the conditional plans.
