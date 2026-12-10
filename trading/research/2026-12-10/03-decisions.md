# 03 - Trader and risk-manager decisions, 2026-12-10

**Mode: paper.**

**Account:** Robinhood Agentic "MCP" ••••3812 (limited margin).
- Value $0.00, cash $0.00, buying power $0.00. No positions and no open orders.
- Source: Robinhood `get_portfolio`, `get_equity_positions` and `get_equity_orders` at 14:45Z; `get_portfolio` again at
  15:06Z.
- This is the **fifth run in a row** with the account unfunded.

**Market read** (01-market.md): **neutral.**
- CPI came in line and the Fed hike is done.
- Breadth is narrow, the 10Y and the dollar are rising, and the shutdown deadline is Friday 12-11.
- The tape weakened after the open. At 15:02Z SPY was 719.05 (-0.8%), QQQ 651.42 (-0.3%) and IWM 268.05 (-1.6%)
  (Robinhood).

## Holdings
- None, so stops, max holding days and take-profit do not apply.
- Portfolio review: n/a.
- For any future pairing: SHOP and AVGO are both high-beta (1.7 / 2.2), with 60-day correlation 0.34. Do not hold both at
  once (Quant, Tauric bars).

## Shortlisted names (1-4 week horizon)
| | SHOP | AVGO | AAPL |
|---|---|---|---|
| **Last** (Robinhood 15:02Z) | 152.84 (-0.8%) | 338.70 (+7.1%; high about 344) | 349.91 (-0.7%) |
| **Tauric 12m stance** | positive. Daily report 12-09/12-10; **deep run 12-10 positive** | positive. Daily report 12-09/12-10; **deep run 12-10 positive (conditional)** | neutral. Daily report 12-09/12-10; no deep run |
| **Rating** | **Hold / watch** | **Overweight (conditional), not Buy** | **Hold** |
| **Entry zone** | (a) Daily close >157.3 (top of the 155.4-157.3 rejection band), then a limit ≤ last +0.5%. (b) Pullback limit 147.5-148.5 with the 10Y <5.05% | Limit 331-335, only after a hold signal: a dip into the zone and a close back above 335. Not above 338-340 | Range-low limit 346-347.5, or a close above 360.8 held for 2 sessions |
| **Invalidation (stop)** | (a) max(entry×0.93, 146.2). (b) Close <140.9 (-4.8%) | Close <319.9 (-3.9% from 333; inside the 7% rule) | Close <339.5 |
| **Target** | 165, then 174 | 364 (take half), 366 | 358, then 375 |
| **Size under the rules** | 1 share (about $148-157) ≤ $250 | Fractional, about $230 (about 0.69 sh); 1 share >$250 | Fractional, about $230 (about 0.66 sh) |
| **Deciding evidence** | Best relative strength (+25.8 pp over 3m) and a positive deep run. Against: the trigger is unmet (intraday high 155.40) and the stock is fading. Its own breakout signal stopped out first in 9 of 13 cases last year. Breakout R:R about 0.8 (Quant, SHOP-bear) | Beat and raise; 47/50 buy ratings; the deep run gives 2.4R at 333. Against: the last 4 post-earnings moves faded 6-15% within 20 sessions; 344-346 failed on 12-03; beta 2.2; $72B of AI lease guarantees (Quant, Risk, deep run) | Only mega-cap above its 20/50/200; beta 0.56. Against: the last 8 range breakouts gave 0 targets; Tauric "hold, not a buy"; about $70M of non-10b5-1 insider sales (Equity, Quant) |
| **Risk that changes the view** | **Bull:** a close >157.3 on volume with the 10Y easing. **Bear:** a close <147 / 10Y >5.05% / weekend shutdown | **Bull:** a dip-and-hold at 333-335, then a close >345.67. **Bear:** a close <327, Anthropic or AI-credit headlines, QQQ -3% on a yields-down day | **Bull:** a close >360.8 that holds. **Bear:** a close <343.7, Nasdaq-100 rebalance selling 12-18/12-21 |

**Rejected:**
- SNOW: needs a close >310; it is the 4th name.
- MSFT: downtrend.
- NVDA: legal overhang.
- MU: earnings 12-17.
- All watchlist ETFs: no setups (02-sweep).
- XLV: below the 183.5-184.5 hold zone. Yesterday's stop level (close <179.9) is still intact.
- XLI: below the 200-day of 172.32.

## Decision
**No name is rated Buy today, so no order would have been placed, even in live mode.**

Reasons:
1. **SHOP.** The deep run is positive, but only on a close above 156.3, which is not met. Price is fading to 152.8, and the
   breakout signal has a poor base rate. Raise the trigger to a close >157.3 (the top of the rejection band).
2. **AVGO.** The deep run is positive for the 331-335 pullback, but the price is still 338.7, above the zone. A fill during
   a gap-fade has a poor history, and both the deep run and our team say do not chase. It is a candidate only after a
   dip-and-hold.
3. **AAPL.** Low reward, a neutral Tauric stance, and no deep run.
4. **Backdrop.** A weakening tape (IWM -1.6%) with a shutdown deadline over the weekend argues against a new high-beta long
   right before Friday's close.
5. **No money.** The account has $0 of settled cash, so no order could be funded anyway.

## Plan for Fri 12-11
- **SHOP:** buy only after a daily close >157.3 (or a pullback limit at 147.5-148.5). Re-check the shutdown status first.
- **AVGO:** after a dip into 331-335 followed by a close above 335:
  - Rate it Buy, about $230 fractional, limit ≤ last +0.5%.
  - Stop: a close <319.9.
  - Target 364.
  - This needs the 12-10 deep run to still apply, or a fresh one if the price story changes.
- **AAPL / XLV / XLI / XLE:** watch-list levels as above.
