# ANET - Quant Research, 2026-12-15

Question: is ANET a good 1-4 week long swing entry today (~190.5), and where is it invalidated? Plan under review: entry 188-192, stop 182 (close basis), targets 204-205 then 212-217.

Research only. No orders were placed and no Robinhood tools were called.

## Sources and method

- **Bars:** `raw/ANET-list_security_history.json` and `raw/SPY-list_security_history.json` (Tauric `list_security_history`, 1d, split/dividend adjusted). Each has 127 sessions from 2026-06-15 to 2026-12-14, `stale: false`. The 12-14 bar is `unsettled` but `session_complete: true` (per 02-sweep-stocks.md), so its volume may still be revised.
- **Technicals:** `raw/ANET-get_security_technicals.json` (Tauric, through 2026-12-14, `settled_through` 2026-12-11).
- **Live data:** one Tauric `get_security_quote` and three Tauric `list_news` calls, made 2026-12-15 at about 14:41Z.
- **Computed:** every return, volatility, drawdown, beta/correlation, ATR, empirical stop test, pivot and volume ratio below. I worked these out with python3 from the saved bars; they are not vendor figures. Each one describes the 6-month window 2026-06-15 to 2026-12-14 only.

## Live quote (Tauric get_security_quote, 2026-12-15 14:40:55Z)

- Last price 191.12, up 1.03%. Previous close 189.23 (12-14).
- Today so far: open 190.46, high 194.18, low 189.00, volume 692,528. Tauric's 20-day average volume is 7.15M.
- 52-week range is 115.42 to 217.41. Market cap is $241.4B.
- Today's intraday low of 189.00 is holding above the 186-188 support band.

## Returns (computed, closes)

| Window | From (date, close) | ANET | SPY | ANET minus SPY |
|---|---|---|---|---|
| 5d | 2026-12-07, 191.20 | -1.03% | -3.30% | +2.3pp |
| 20d | 2026-11-13, 197.29 | -4.09% | -7.56% | +3.5pp |
| 60d | 2026-09-18, 199.39 | -5.10% | -8.45% | +3.4pp |
| 120d | 2026-06-24, 161.74 | +17.00% | -4.66% | +21.7pp |

ANET has outperformed SPY in every window, but its absolute return over 5, 20 and 60 days is negative. SPY itself is in a down-leg.

## Risk (computed)

**Volatility (log returns, annualized):**
- 20-day: **74.6%**.
- 6-month: **62.5%**, which is about 3.9% per day. SPY's 6-month volatility is 16.9%.

**Max drawdown (close basis, 6-month window):**
- **-26.57%**, from 216.74 on 2026-10-09 to 159.16 on 2026-11-05.
- The 12-14 close is -12.69% below the 6-month closing high.

**Largest daily moves:**

| Down days | Up days |
|---|---|
| 2026-11-20: -12.32% | 2026-11-09: +8.62% |
| 2026-11-05: -11.46% | 2026-07-08: +8.40% |
| 2026-10-30: -8.71% | |

**Beta and correlation vs SPY (daily simple returns, dates aligned, 126 returns):**
- 6-month: **beta 2.54, correlation 0.69**.
- Last 60 sessions: beta 2.54, correlation 0.79.
- Tauric-sourced articles quote a beta of 1.60, which is a longer-window figure. Over this window the stock behaves like a leveraged AI-tape proxy.

**ATR:**
- Wilder ATR(14) is **11.63** (computed). This matches Tauric technicals (`atr` 11.6346, `atr_5` 11.05).
- The simple 14-day mean true range is 10.93.

## Stop distance and reward-to-risk (computed)

| Entry | Distance to 182 | As % | In ATR | R:R to 204.5 | R:R to 212 | R:R to 217 |
|---|---|---|---|---|---|---|
| 188 | 6.0 | 3.2% | 0.52 | 2.75 | 4.00 | 4.83 |
| 190 | 8.0 | 4.2% | 0.69 | 1.81 | 2.75 | 3.38 |
| **190.5** | **8.5** | **4.5%** | **0.73** | **1.65** | **2.53** | **3.12** |
| 192 | 10.0 | 5.2% | 0.86 | 1.25 | 2.00 | 2.50 |

At 190.5, the 182 stop is less than one ATR away, or about 1.1 daily standard deviations. It sits well inside normal noise. Note that 02-sweep-stocks.md called this distance "about 1 ATR"; it is 0.73 ATR from 190.5.

## Empirical stop test (computed, 6-month window)

**Method:** take every session from 2026-06-15 to 2026-11-13 (n=107; each needs 20 forward sessions). Count which comes first on a close basis within 20 sessions: a close at or below -4.5%, or a close at or above +7%.

| Rule | Stop hit first | Target hit first | Neither |
|---|---|---|---|
| -4.5% / +7% (close/close) | **66 (62%)** | 41 (38%) | 0 |
| -4.5% / +7% (target on intraday high) | 58 (55%) | 48 (45%) | 0 |
| -4.5% / +11.3% (~212 from 190.5) | 72 | 21 | 14 |
| -6% / +7% | 59 | 45 | 3 |
| -8% / +7% (~175 stop) | 45 | 54 | 8 |
| -10% / +7% | 38 | 59 | 10 |
| Conditional: close above SMA50 (n=37, from 08-25) | 24 | 13 | 0 |

- **Absolute-level variant:** the 31 sessions that closed between 184 and 196. A close below 182 came first 8 times, and a close at or above 204.5 came first 21 times. Neither happened 2 times. Most of these sessions fall in the Jul-Sep uptrend, so this result depends on the regime.
- **Worst close within 20 sessions** (25th/50th/75th percentile): -13.6%, **-7.5%**, -3.7%. The median 20-session adverse excursion is larger than the 4.5% stop.
- **Expectancy at 190.5 (inference from the figures):** with 38% wins at +1.65R and 62% losses at -1R, the trade is roughly breakeven, about 0.0R, before the T2 runner. The sample is small and comes from a regime that included a 26% drawdown.

## Support and resistance (computed from bars; 5-bar pivots)

**Support:**
- 186.3-188: 12-07 low 186.32; 12-10 low 187.66; SMA20 186.54; SMA50 187.60 (Tauric 187.60).
- 184.59: 12-11 low.
- 181.3-182.8: Ichimoku cloud bottom 181.30 (Tauric); 08-20 low 182.83; 09-03 low 181.27.
- 174.7-176.8: 11-27 close 174.73; 10-16 low 176.77.
- 172.4: SMA200 (Tauric).
- 154.5-158.3: 11-25 low 154.51 (6-month low); 11-05 low 158.35.

**Resistance:**
- 194.2-194.6: today's high and the Ichimoku conversion line.
- 200.4-204.7: 11-19 high 200.42; 12-10 high 201.75; 12-14 high 204.05; 12-03 high 204.66. This is a double top.
- 206.1-208.3: 08-27 high and 09-22 high; Bollinger upper band 207.98.
- 211.5-212.2: 08-12 high, 09-25 high and 11-13 high 212.16.
- 217.41: 10-09, the 6-month and 52-week high.

**Trend context (Tauric technicals, 12-14):**
- ADX 13.99, which means no trend.
- RSI 50.8.
- MACD histogram +0.42.
- Stochastic K 41 below D 56, a bearish cross.
- z-score(75) -0.14.

## 12-14 reversal: volume behaviour (computed)

- **The bar:** O 190.46, H 204.05, L 188.84, C 189.23. Range 15.21, which is 1.3 ATR and the widest range of the last 12 sessions.
- **Close location:** 3% of the day's range, with an upper wick of 13.59.
- **Volume:** 6.36M, which is **0.82x** the prior 20-day average of 7.77M and 0.83x the prior 50-day average of 7.66M. Tauric PVO is -7.75.
- **Reading (inference):** this was a failed breakout on light volume. It was not a high-volume distribution bar, so sellers did not show heavy size. Buyers also did not commit at 204, which confirms the 204-205 lid.
- **Earlier pattern:** the 12-03 rejection at 204.66 came on 1.31x volume, and 12-10's reversal from 201.75 came on 0.83x volume.
- **Possible catalyst:** the gap coincided with a pre-market headline that JPMorgan added ANET to its Analyst Focus List (Tauric list_news art_2DnJ, published 2026-12-14 13:48Z). It is inference that this headline caused the gap.

## News tone (Tauric list_news, sentiment annotations)

**Instrument search, `security:ANET`, collapsed to stories, two pages:**
- 20 stories, dated 2026-11-24 to 2026-12-14.
- Sentiment: **10 bullish, 6 neutral, 4 mixed, 0 bearish**.
- Notable items:
  - JPM Focus List add (12-14).
  - Dell'Oro: ANET gained 2pp of AI back-end Ethernet share in Q3 (11-25 and 12-11).
  - Several "better buy" comparisons citing customer concentration of 26% and 16%.

**Bearish-filter query from 2026-11-15:**
- 3 stories, all dated 2026-11-20. All three are sector-wide sell-off pieces: the Nasdaq 100 worst week since March 2020, the NVDA SEC probe, and the AI-linked slide.
- None is ANET-specific.

**Limits and conflicts:**
- I did not read the non-bearish stories from 11-15 to 11-23 (that would have taken a third page). The sample is small.
- The JPM summary mentions "insider purchases". 02-sweep-stocks.md reports $832M of 10b5-1 insider selling over 90 days. The two conflict; this is unresolved.
- **Tone is positive and stock-specific. The risk is the sector and macro tape** (beta 2.54; SPY -7.6% over 20 days).

## View (inference from the figures above)

1. **Setup:** this is a range trade, not a trend trade. ADX is 14, price is pinned between 186-188 support and the 204-205 double top, and the stock carries beta 2.5 into a falling market. Relative strength is the best part of the case.
2. **Entry:** 190.5 is acceptable but not good. At that price the 182 stop gives only 1.65R to T1, and in this window a 4.5% close stop was hit first 62% of the time. Better choices:
   - A fill at 186-189, closer to support. At 188 the R:R to T1 is 2.75.
   - Or the breakout trigger: a daily close above 205 (ideally on volume above 1.0x the 20-day average).
   - If filling at 190-192, use half size.
3. **Stop / invalidation:**
   - 182 on a close basis is structurally sound. It sits below the 12-11 low (184.59) and both MAs, and next to the cloud bottom (181.3) and the Aug/Sep lows.
   - But it is only 0.73 ATR away, so expect it to be tested.
   - The thesis is invalid on a **close below 181** (cloud bottom and the Aug/Sep pivot lows give way). The next support is 175, then 172 (SMA200).
   - Do not widen to 175 to "give room": that cuts R:R to T1 to 0.9.
4. **Targets:**
   - T1 at 200-204: trim into 200-201, because 11-19 and 12-10 both stalled there.
   - T2 at 212 is reachable only after a close above 205. Over 20 sessions, a +11.3% move came first in only 21 of 107 cases.
   - 217 is a stretch target for a 1-4 week hold.
5. **Sizing (inference):** with 62-75% annualized volatility and beta 2.5, size the position so that a gap through 182 (for example to 175, which is -8%) is still tolerable.

## Tauric usage (this agent)

- 4 calls: `get_security_quote` x1 and `list_news` x3.
- 0 rate-limit rejections and nothing given up.
