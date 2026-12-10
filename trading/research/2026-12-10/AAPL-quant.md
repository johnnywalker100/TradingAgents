# AAPL, Quant Research, 2026-12-10 (Thu, market open)

Research only (paper mode). No Robinhood or order tool was called.

**Data**
- Daily bars: Tauric `get_security_history` (1d, `split_dividend_adjusted`, `complete:true`, `stale:false`). Two pages: 2024-12-10 to 2025-12-09 and 2025-12-10 to 2026-12-09, 501 sessions. The 12-09 bar is `unsettled`.
- SPY: 1y, same tool.
- Intraday: Tauric 15m bars and `get_quotes` at 14:52:27Z: **351.38** (-0.25%). Day: open 348.20, high 351.78, low 346.90.
- The caller's Robinhood price at 14:50Z is **350.94**, used below.
- Indicators: from `raw/stocks-technicals-tauric.json` (through 12-09). ATR(14) Wilder = 7.30, matching Tauric.

## 1. Returns (close to close, through 12-09)

| Window | From | AAPL | SPY | Relative |
|---|---|---:|---:|---:|
| 1w | 12-02 | +0.4% | -1.9% | +2.3pp |
| 1m | 11-09 | +0.5% | -3.7% | +4.2pp |
| 3m | 09-10 | +8.0% | -4.1% | +12.1pp |
| 6m | 06-10 | +21.0% | +0.4% | +20.6pp |
| 1y | 2025-12-10 | +26.8% | +6.5% | +20.3pp |

- Live 350.94 is -0.38% vs the 12-09 close.
- 1y closing high: 358.54 (2026-11-27); intraday all-time high 360.83 (2026-11-13). 1y closing low: 245.84 (2026-01-20).

## 2. Risk

- **Realized volatility (annualized):** 17.5% over 20d, 20.5% over 60d, 25.1% over 1y. Volatility is compressing.
- **ATR(14):** 7.30 (2.1% of price).
- **Max drawdown, 1y (closes):** -12.7%, from 314.69 (2026-06-02) to 274.70 (2026-06-25). Recovered 2026-07-09.
- **Beta and correlation vs SPY:**
  - 1y: beta **0.56**, correlation 0.34.
  - 60d: beta 0.47, correlation 0.47.
  - This is the defensive name of the three.

## 3. Trend and levels (live 350.94)

- **Price vs averages:**
  - SMA20 351.87: -0.3%, sitting on it.
  - SMA50 345.47: +1.6%.
  - SMA200 307.88: +14.0%.
- **Momentum and trend strength:**
  - RSI 53.4.
  - MACD 1.57 vs signal 2.09 (slightly below, flat).
  - **ADX 7.4 (no trend at all).**
  - Bollinger bands 344.1-359.6, a narrow 4.4% width.
- **The 20-session closing range is 342.56-358.54 (width 4.66%).** It has run since about 11-04. Price is at mid-range.

| Type | Level | Dates / reason |
|---|---|---|
| Resistance | 354.7 | 12-08 high |
| Resistance | **358.5-360.8** | 11-27 record close 358.54 / high 359.50; 11-13 all-time high 360.83; upper Bollinger band 359.6 |
| Support | **343.7-346.9** | 12-03 low 343.72; 12-04 close 345.87; SMA50 345.5; today's low 346.90 |
| Support | 340.56 | 11-20 low (range floor) |
| Support | 338.4 | 10-20 pivot low |
| Support | 325.1 | 11-03 pivot low |

## 4. Base rate: range breakouts (Tauric bars 2025-01-09 to 2026-12-09)

**Method.**
- Event: the first daily close above the prior 20-session closing high, where that 20-session range was narrower than 6% (a tight range).
- 14 events.
- Walk forward 20 sessions. The target counts on an intraday high, the stop on an intraday low. A session that hits both counts as a stop.

| Rule (from the breakout close) | n | Target first | Stop first | Neither | Median 20d |
|---|---:|---:|---:|---:|---:|
| Tight-range breakout, +5% / -3.8% | 14 | 5 (36%) | 6 (43%) | 3 | +2.5% |
| Tight-range breakout, +3.6% / -3.6% | 14 | 6 (43%) | 6 (43%) | 2 | +2.5% |
| Any new 20d closing high, +5% / -3.8% | 85 | 27 (32%) | 44 (52%) | 14 | +1.0% |
| Baseline: every day, +5% / -3.8% | 464 | 45% | 47% | 7% | +2.7% |

- **Recent breakouts have failed.** The 8 events from 2026-09-01 to 11-11 produced 0 targets, 6 stops and 2 flat timeouts.
- The earlier events (2025-06-30, 08-07, 10-20; 2026-04-15, 08-28) mostly worked. Those came in rising-volatility, trending phases; the current ADX is 7.
- *Inference:* in this range, AAPL breakouts have been bought only to fade back. A new-high trigger has had worse odds than buying on a random day.

## 5. Tone (Tauric `list_news`, `security:AAPL`, collapsed to stories)

- **Coverage:** the 20 most recent stories, 12-09 11:45Z to 12-10 12:47Z. The 14-day window was not exhausted, because of the request budget.
- **Counts:**
  - Sentiment: **4 bullish, 13 neutral, 2 mixed, 1 bearish** (the bearish one is a market wrap).
  - Impact: 1 high, 14 medium, 5 low.
- **Content:** mostly low-information (app charts, deals, a service outage on 12-08/12-09, Emmy nominations).
- **Bullish:**
  - 247WallSt buy, PT 402.
  - Fool "best Mag-7 YTD".
  - Note that one Fool piece cites an average Street target of **$348, below the price**.
- **Risk items still open:** memory-cost margin squeeze (GM guide 45-46%); OpenAI filing 12-18.

## 6. Trade math (live 350.94)

| Plan | Entry | Stop | Risk | Target | R:R |
|---|---:|---:|---:|---|---|
| Breakout (close >358.54) | about 359.5 | 345.5 (below 12-04 close and SMA50; 1.9 ATR) | 14 (3.9%) | 375 (range height of 16 added to the top) | **1.1R** |
| Range-low buy (inference) | 346-347.5 | 340.0 (below the 11-20 low of 340.56) | about 7 | 358 (range top) | **about 1.6R** |
| Now, mid-range | 350.9 | 340.0 | 10.9 | 358.5 | 0.7R |

## Verdict

**Neutral. Not an entry today.**

- **Against an entry now:**
  - The price is mid-range (350.9 in 342.6-358.5) with ADX 7.4: no trend and no trigger.
  - The breakout plan pays only about 1.1R.
  - AAPL's breakouts from this same range have failed 8 times in a row since September.
- **For:** it is the steadiest of the three names.
  - Beta 0.56; correlation to SHOP 0.24 and to AVGO 0.13 over 1y.
  - +20pp relative strength over 6m and 1y.
  - It suits a low-risk diversifier only if bought near **346-347.5**, with a stop under 340.
- **Invalidation:**
  - A daily close below **343.7** (the 12-03 low) breaks the range floor zone.
  - A close below **340.5** (the 11-20 low) ends the range thesis and points toward 325-338.
- A close above **360.8** (the all-time high) would be the first clean breakout. Given the base rate, treat it as needing a hold for 2 sessions before trusting it.

## Portfolio note (all three names, daily log returns)

| Pair | 1y correlation (2025-12-11 to 12-09) | 60d correlation (09-16 to 12-09) |
|---|---:|---:|
| SHOP / AVGO | 0.20 | 0.34 |
| SHOP / AAPL | 0.24 | 0.41 |
| AVGO / AAPL | 0.13 | 0.16 |

- An equal-weight basket of the three had 31.9% annualized volatility over 1y, against 60.3% / 50.9% / 25.1% for SHOP / AVGO / AAPL on their own.
- Pairwise correlation is low, but SHOP (beta 1.7) and AVGO (beta 2.2) both carry high market beta. A broad selloff would hit both together.
