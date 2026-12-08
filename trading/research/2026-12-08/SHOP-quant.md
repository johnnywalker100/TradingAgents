# SHOP, Quant Research, 2026-12-08 (Tue)

Research only (paper mode). No Robinhood or order tool was called.

**Data.** Daily bars come from Tauric `get_security_history` (1d, `split_dividend_adjusted`, `stale:false`). There are two windows: 2025-12-09 to 2026-12-07 (250 sessions; the 12-07 bar is `unsettled` but `session_complete`) and 2024-12-09 to 2025-12-08 (250 sessions, used only for the stop statistics). SPY comes from the same tool for the same 1y window. The live price is Tauric `get_security_quote` at 2026-12-08 14:50:59Z: **151.63**. Today so far: open 147.68, high 151.93, low 146.20, volume 0.55M. News comes from Tauric `list_news` (`security:SHOP`, from 2026-11-24, collapsed to stories, two pages, 20 stories). Everything was computed with `python3 -I`. My SMA20/50/200 match the brief's Tauric technicals (140.92 / 153.77 / 131.59). This file updates `2026-12-07/SHOP-quant.md`.

## 1. Returns (close to close, through 12-07; SPY over the same dates)

| Window | Dates | SHOP | SPY | Rel. |
|---|---|---:|---:|---:|
| 5d | 11-30 to 12-07 | +7.42% | -1.61% | +9.0pp |
| 1m (21) | 11-05 to 12-07 | +2.27% | -1.62% | +3.9pp |
| 3m (63) | 09-08 to 12-07 | +9.63% | -5.62% | +15.3pp |
| 6m (126) | 06-08 to 12-07 | +32.71% | -1.95% | +34.7pp |
| ~1y | 2025-12-09 to 12-07 | -8.05% | +6.72% | -14.8pp |

Today +3.1% (151.63 vs 147.02). The 1y closing high was 179.22 on 10-12, and the live price is -15.4% below it. The 1y closing low was 95.40 on 05-13.

## 2. Risk

- **Realized volatility (annualized, log returns).** 58.8% over 20d, 57.4% over 60d, 60.5% over 1y. That is about 3.7% per day, or roughly 5.6 points at 151.
- **ATR(14), Wilder.** 8.44 at 12-07, or 5.74% of the close. It rose from 7.98 on 12-04 because of the 12-07 range of 9.5 points. A 7% rule stop is only **1.26 ATR**.
- **Max drawdown (1y, closes).** -44.16%, from 170.83 (2025-12-26) to 95.40 (2026-05-13). The latest leg ran from 179.22 (10-12) to 123.72 (11-20), a -31.0% drop.
- **Beta and correlation vs SPY (daily log returns, dates aligned).** Over 60d (09-11 to 12-07): beta 1.76, correlation 0.63. Over 1y: beta 1.67, correlation 0.42. On 12-07, SHOP rose +3.8% while SPY fell -1.0%, which was idiosyncratic. Inference: a hawkish FOMC (12-09) or a hot CPI (12-10) would still hit it at roughly 1.7-1.8x the index.

## 3. Trend and levels (live 151.63)

| | Level | Close 12-07 | Live |
|---|---:|---:|---:|
| SMA20 | 140.92 | +4.33% | +7.60% |
| SMA50 | 153.77 | -4.39% | -1.39% |
| SMA200 | 131.59 | +11.73% | +15.23% |

- **The 12-07 candle was a failed breakout.** It opened 149.00 (a +5.2% gap), tagged **156.24** (above the SMA50) and closed 147.02, near the low of 146.71 and below the open. Volume was 14.5M, 2.10x the 20d average of 6.94M. The Fool's "+7.12%" and IBTimes' "+8.96% to 154.36" were intraday prints; the close was +3.78%. Inference: there was heavy supply at the SMA50 and 152-156 band. This confirms that band as resistance rather than clearing it.
- **Today.** The low of 146.20 slightly undercut the 12-07 low of 146.71 and then reversed to about 151.6. Inference: buyers defended the 146-147 area. It has now been tested twice, so it is the near support.
- **Swing pivots** (3-bar fractals over 130 sessions, Tauric bars):
  - Resistance: **152.5-153.8** (Ichimoku cloud bottom 152.46 per the brief; SMA50 153.77; 11-04 high 153.72). Then **156.24** (12-07 high), **160.9-162.1** (11-02 high 160.88; 10-30 high 162.10), and **165-168** (10-22 to 10-29 closes).
  - Support: **146.2-147** (12-07 and 12-08 lows; 12-07 close). Then **140.9-141.7** (SMA20; 12-03 and 12-04 closes), **137.5** (12-03 low), **135.65** (11-03 low) and **122.83** (11-20 swing low).

## 4. How often a 7% stop is hit (historical, Tauric bars 2024-12-09 to 2026-12-07)

The method enters at each daily close from 2025-01-08 to 2026-11-06 (n = 460 overlapping 20-session windows). A window counts as stopped out if any intraday low in the next 20 sessions is at or below -7%.

| Measure | Result |
|---|---:|
| Low touches -7% within 20 sessions, all windows | **56%** |
| Same, when RV20 was within ±25% of today's 58.8% (n = 273) | **60%** |
| A daily close at or below -7% within 20 sessions (all / similar vol) | 47% / 52% |
| Driftless GBM barrier estimate at RV20 58.8% (RV60: 65%) | 66% |
| +15% rule target touched within 20 sessions | 39% |
| -7% / +15%: target first / stop first / neither | 31% / 53% / 16% |
| -7% / +10% (~163 from 148): target first / stop first / neither | 43% / 51% / 6% |

Caveats: the windows overlap heavily, so there are only about 23 independent samples. The sample includes the 2025-04 tariff crash and the 2026-02 and 2026-05 earnings drops. Inference: at today's volatility, the rule's 7% stop is a coin-flip-or-worse proposition. It sits about 1.3 ATR away, inside a 1σ 20-session move of ±16.6%. The rough expectancy of -7/+15 is +0.31×15 - 0.53×7 ≈ +0.9% per trade before costs, which is thin, and the FOMC and CPI land in the first three sessions of the hold.

## 5. Tone (news annotations, `security:SHOP`, 11-29 to 12-07, 20 stories)

- **Count.** 11 bullish, 4 neutral, 2 mixed, 3 bearish.
- **Bearish stories.** Two are from 11-30 (the Black Friday +21% "slowing share" angle, citing Deutsche Bank). The third is the 12-07 Fool market wrap, which is bearish on the market (NVDA, TSLA) but notes SHOP up.
- **Since 12-01.** Every SHOP-specific story is bullish or neutral:
  - BFCM total of $18.1B, +24% (12-06).
  - The Meta Muse EU launch with Shop Pay integrated (12-07, two stories, one high impact).
  - Morgan Stanley's vertical-software list with a $192 PT (12-01 and 12-03).
  - An Adobe Cyber Monday record (12-07, high impact).
- **Neutral counterpoints.** AI agents placed only about 0.02% of revenue on Shopify stores (12-07 SEJ; 12-02 The Star).
- **Read.** Tone is net bullish, but it is concentrated in a single BFCM and agentic-AI news cluster that the 12-07 reversal suggests is already priced.

## 6. Trade math (rule stop of 7%, rule target of 15%)

| Entry | 7% stop | Stop vs structure | 15% target | Structure target / R:R |
|---|---:|---|---:|---|
| 151.6 (live) | 141.0 | about equal to SMA20 (140.92); 1.26 ATR | 174.4 | T1 162 → 1.0R; T2 166.5 → 1.4R |
| 148.0 (limit) | 137.6 | just above the 12-03 low of 137.53, below SMA20 | 170.2 | T1 162 → 1.35R; T2 166.5 → 1.8R |
| 146.5 (support retest) | 136.2 | below 137.5 and above 135.65 | 168.5 | T1 162 → 1.5R; T2 166.5 → 1.95R |

## Verdict

**Conditional, and not at the live price.**

- **Entry zone.** A limit at 146.5-148.5, the 12-07 and 12-08 lows and the 12-07 close.
- **Invalidation.** A daily close below 140.9 (SMA20), with the hard 7% stop at about 137.6 from 148.
- **Targets.** 162 (T1), then 165-168. The +15% rule target of about 170 is reached first only about 31% of the time.
- **Alternative trigger (inference).** A daily close above 156.24, the 12-07 high, would clear the SMA50 and the failed-breakout high. In that case a smaller entry is better than buying 151-153 into resistance.
- **Sizing.** Because the stop-hit odds run 56-60%, beta is 1.76 and FOMC and CPI land on 12-09 and 12-10, use the smallest size the rules allow, or wait until after CPI.
