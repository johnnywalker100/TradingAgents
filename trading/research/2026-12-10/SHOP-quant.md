# SHOP, Quant Research, 2026-12-10 (Thu, market open; the day after FOMC, CPI out in line)

Research only (paper mode). No Robinhood or order tool was called.

**Data**
- Daily bars: Tauric `get_security_history` (1d, `split_dividend_adjusted`, `complete:true`, `stale:false`), 2025-12-10 to 2026-12-09, 250 sessions. The 12-09 bar is `unsettled` but `session_complete`.
- Prior year for base rates: `2026-12-09/raw/bars-SHOP-prior.json` (2024-12-09 to 2025-12-08). That gives 501 sessions in all.
- SPY: same tool and window.
- Intraday: Tauric 15m bars (14:30-15:00Z) and `get_quotes` at 14:52:27Z: **154.75** (+0.43%). Day so far: open 150.78, high 155.40, low 150.78.
- The caller's Robinhood live price at 14:50Z is **154.15**. All "live" figures below use 154.15.
- Indicators: from `raw/stocks-technicals-tauric.json` (through 12-09).
- Computations: `python3 -I`. My SMA50 (154.03) and SMA200 (131.94) match Tauric's exactly. ATR is Wilder ATR(14) = 8.21, matching Tauric.

## 1. Returns (close to close, through 12-09)

| Window | From | SHOP | SPY | Relative |
|---|---|---:|---:|---:|
| 1w (5) | 12-02 | +8.1% | -1.9% | +10.0pp |
| 1m (21) | 11-09 | +1.3% | -3.7% | +5.0pp |
| 3m (63) | 09-10 | +21.7% | -4.1% | +25.8pp |
| 6m (126) | 06-10 | +42.4% | +0.4% | +42.0pp |
| 1y (250) | 2025-12-10 | -8.5% | +6.5% | -15.0pp |

- Live 154.15 is +0.05% vs the 12-09 close. SPY is -0.15% (723.68 at 14:52Z).
- 1y closing high: 179.22 (2026-10-12); intraday high 180.88. 1y closing low: 95.40 (2026-05-13).

## 2. Risk

- **Realized volatility (annualized, daily log returns):** 57.9% over 20d, 56.9% over 60d, 60.3% over 1y. That is about 3.6% a day, or about 5.6 points.
- **ATR(14), Wilder:** 8.21 at 12-09 (5.3% of price).
- **Max drawdown, 1y (closes):** -44.2%, from 170.83 (2025-12-26) to 95.40 (2026-05-13). It recovered on 2026-10-09 (close 170.85). The latest leg fell -31.0%, from 179.22 (10-12) to 123.72 (11-20).
- **Beta and correlation vs SPY:**
  - 1y (2025-12-11 to 12-09, 249 returns): beta **1.66**, correlation 0.42.
  - 60d (09-16 to 12-09): beta **1.78**, correlation 0.64.

## 3. Trend and levels

- **Price vs averages (live 154.15):**
  - SMA20 141.23: +9.1%.
  - SMA50 154.03: +0.1%. This is the first close above SMA50 (12-09) since 11-04.
  - SMA200 131.94: +16.8%.
- **Momentum and trend strength:**
  - RSI14 58.1.
  - MACD -0.95 vs signal -3.43. The bullish cross was 12-01, and MACD itself is still negative.
  - ADX 16.8 (no established trend).
  - Stochastic %K 82, and the price is at the upper Bollinger band (156.24). It is short-term stretched after +15.5% from the 11-25 close.
- **Ichimoku cloud:** 152.46-162.24. Price is inside it.

| Type | Level | Dates / reason |
|---|---|---|
| Resistance | **155.4-157.3** | Today's high 155.40; 12-07 high 156.24 (that day closed 147.02, a failed breakout); 12-09 high 157.27; 08-28 high 156.49. **The trigger 156.3 sits inside this band.** |
| Resistance | 158.9 | 08-14 pivot high 158.87 |
| Resistance | 162.2 | Ichimoku cloud top |
| Resistance | **163.3-165.4** | 10-15 low 163.25 and 10-22 low 165.41 (old October range floor). Target 1 is here. |
| Resistance | 168-174.3 | Late-October closes; 10-21 close 174.29. Target 2 is here. |
| Support | 150.2-150.8 | 12-09 low 150.195 and today's low 150.78 |
| Support | **146.2-147.0** | 12-07 and 12-08 lows; 12-07 close |
| Support | **140.9-141.2** | SMA20 141.23; 12-03 close 140.92 |
| Support | 137.5 / 135.65 | 12-03 low / 11-03 low |
| Support | 122.83 | 11-20 swing low |

## 4. Base rate: closes above a prior swing high and the 50-day

**Method.**
- Event: the first daily close above the prior 20-session closing high **and** above SMA50, on a day when the previous session did not meet both conditions.
- Window: Tauric bars from 2025-02-24 (the first day with a 50d SMA) to 2026-11-09 (so each event has 20 sessions after it). 27 completed events; the 12-09 event is still open.
- Walk forward 20 sessions. The target counts on an intraday high, the stop on an intraday low. A session that hits both counts as a stop.

| Rule (from the event close) | Window | n | Target first | Stop first | Neither |
|---|---|---:|---:|---:|---:|
| +7% / -7% | last 1y (since 2025-12-10) | 13 | **4 (31%)** | **9 (69%)** | 0 |
| +7% / -7% | 2y | 27 | 12 (44%) | 15 (56%) | 0 |
| Baseline: every day, +7% / -7% | 2y | 448 | 51% | 47% | 2% |
| Trade scaled: T1 165 (+5.57%) / stop 143.3 (-8.32%) | 1y | 13 | 7 (54%) | 5 (38%) | 1 |
| same | 2y | 27 | 16 (59%) | 10 (37%) | 1 |
| T2 174 (+11.3%) / stop 143.3 | 1y | 13 | **1 (8%)** | 10 (77%) | 2 |
| T1 / stop on a **close** at or below 143.3 | 2y | 27 | 18 (67%) | 7 (26%) | 2 |

Other measures:
- Median 20-session return after an event: -1.6% over the last 1y and +1.8% over 2y, against +4.0% for every day over 2y.
- SMA50 up-crosses (any close crossing above SMA50): 1y 5 of 11 target first (45%), 2y 8 of 19 (42%).

Failed breakouts in the last year:
- 2025-12-10, 12-19, 12-26
- 2026-04-17
- 2026-08-13: -18.8% over the next 20 sessions
- 2026-10-09: -12.8%

Rough expectancy before costs, inference from the table:
- T1 trade, 1y: 0.54 × 5.57 - 0.38 × 8.32 = **about -0.1%**.
- T1 trade, 2y: about **+0.2%**.
- T2 trade, 1y: strongly negative.

**Caveats.**
- The samples are small (n = 13 and 27), and the events cluster (July 2025, July 2026).
- The sample includes the 2026-02, 2026-05 and 2026-11 earnings gaps. There is no earnings date inside the forward window now (next: 2027-02-10).

## 5. Tone (Tauric `list_news`, `security:SHOP`)

- **12-09 12:00Z to now:** 3 stories. 1 bullish (Fool recap of the BFCM $18.1B, +24%, with AI-channel orders 6.6x), 2 neutral (a Baystreet TSX wrap; a Forbes piece on agent-safe stores).
- **11-29 to 12-09** (yesterday's count): 11 bullish, 4 neutral, 2 mixed, 3 bearish.
- No new SHOP-specific catalyst today. The small sample is dominated by the BFCM and agentic-commerce cluster.

## 6. Trade math (live 154.15)

| Plan | Entry | Stop | Risk | T1 165 | T2 174 |
|---|---:|---:|---:|---|---|
| Breakout (close >156.3) | 156.5 | 143.3 (1.6 ATR) | 13.2 (8.4%) | 8.5 → **0.64R** | 17.5 → 1.33R |
| Pullback to support (inference: preferred) | 147.5-148.5 | daily close < 140.9 (about 140.5) | about 7.5 | about 17 → **2.3R** | about 26 → 3.5R |

## Verdict

**Neutral. Not an entry at 154.15, and the 156.3 trigger is not met.** Today's high so far is 155.40, under the 155.4-157.3 band that has rejected price on 12-07 and 12-09.

- **For:**
  - Trend repair: the first close above SMA50 (12-09), price above SMA200, and the MACD bull cross on 12-01.
  - Strong relative strength: +25.8pp vs SPY over 3m.
- **Against:**
  - The breakout entry pays 0.64R to T1, with roughly zero historical expectancy.
  - In the last year, SHOP's own 20-day-high/SMA50 breakouts hit -7% before +7% in **69%** of cases (9 of 13).
  - Beta is 1.7-1.8 into a government-funding deadline (12-11).
- **If the trigger prints** (a daily close >156.3 on volume above the 20d average of about 7.3M): smallest size only. Entry about 156.5, stop 143.3, T1 165 / T2 174. Historical T1-first is 54-59%, T2-first 8-26%.
- **Preferred (inference):** a limit at 147.5-148.5 on a retest of the 12-07/12-08 lows. Stop on a close below 140.9, T1 165, about 2.3R.
- **Invalidation:**
  - A daily close below **146.2** makes 12-07 and 12-09 two failed breakouts at SMA50.
  - A close below **140.9** (SMA20 / 12-03 close) ends the setup.
