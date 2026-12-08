# XLV, Quant Research, 2026-12-08 (Tue)

Research only (paper mode). No Robinhood or order tool was called.

**Data.** Daily bars come from Tauric `get_security_history` (1d, `split_dividend_adjusted`, `stale:false`). There are two windows: 2025-12-09 to 2026-12-07 (250 sessions; the 12-07 bar is `unsettled` but `session_complete`) and 2024-12-09 to 2025-12-08 (used only for the stop statistics; there is a small adjustment-basis seam at 2025-12-08/09). SPY comes from the same tool. The live price is Tauric `get_security_quote` at 2026-12-08 14:51:11Z: **185.20** (-0.08%). Today so far: open 185.13, high 185.93, low 184.69, volume 1.23M. News comes from Tauric `list_news` (`security:XLV`, from 2026-11-08, collapsed to stories). Everything was computed with `python3 -I`. My SMAs match the brief's Tauric technicals (184.25 / 179.39 / 161.44). This file updates `2026-12-07/XLV-quant.md`.

## 1. Returns (close to close, through 12-07; SPY over the same dates)

| Window | Dates | XLV | SPY | Rel. |
|---|---|---:|---:|---:|
| 5d | 11-30 to 12-07 | +1.11% | -1.61% | +2.7pp |
| 1m (21) | 11-05 to 12-07 | +0.23% | -1.62% | +1.9pp |
| 3m (63) | 09-08 to 12-07 | +11.32% | -5.62% | +16.9pp |
| 6m (126) | 06-08 to 12-07 | +22.42% | -1.95% | +24.4pp |
| ~1y | 2025-12-09 to 12-07 | +25.66% | +6.72% | +18.9pp |

The 1y closing high was 189.66 on 11-04, and the live price is -2.4% below it. The 1y intraday high was 192.32 on 11-05.

## 2. Risk

- **Realized volatility (annualized).** 21.3% over 20d, 19.3% over 60d, 17.2% over 1y. Short-term volatility is running above the 1y norm.
- **ATR(14), Wilder.** 3.39, or 1.83% of the close. A 7% rule stop is **3.82 ATR** away, far below any structure.
- **Max drawdown (1y, closes).** -10.47%, from 158.24 (02-27) to 141.67 (04-29). The latest pullback ran from 189.66 to 177.24, a -6.5% drop (11-04 to 11-20).
- **Beta and correlation vs SPY.** Over 60d (09-11 to 12-07): beta 0.30, correlation 0.32. Over 1y: beta 0.26, correlation 0.23. Inference: XLV is the low-beta leg of the shortlist, and it diversifies SHOP (beta 1.76) going into the FOMC and CPI.

## 3. Trend and levels (live 185.20)

| | Level | Close 12-07 | Live |
|---|---:|---:|---:|
| SMA20 | 184.25 | +0.59% | +0.52% |
| SMA50 | 179.39 | +3.32% | +3.24% |
| SMA200 | 161.44 | +14.81% | +14.72% |

- **Price action.** Price is above all three averages, and the averages are stacked bullishly. The MACD sits just below its signal (0.891 vs 1.054, per the brief's Tauric technicals). That fits a flat consolidation at 180.5-186.5 since 11-24. The 12-07 bar (186.40 / 186.54 / 184.58 / 185.34) was an inside-ish day on 0.93x the 20d volume. Today is holding 184.7-185.9, a 1.24-point range, which is tight.
- **Swing pivots** (3-bar fractals over 130 sessions):
  - Resistance: **186.2-186.5** (12-04 and 12-07 highs), **189.66** (11-04 closing high), **191.3-192.3** (11-16 and 11-05 highs).
  - Support: **184.2-184.6** (SMA20; 12-04 and 12-07 lows), **180.56** (12-01 swing low), **179.4** (SMA50), **176.71** (11-20 swing low), **177.07** (10-28 swing low).

## 4. How often a 7% stop is hit (historical, Tauric bars 2024-12-09 to 2026-12-07)

The method enters at each daily close from 2025-01-08 to 2026-11-06 (n = 460 overlapping windows of 20 sessions).

| Measure | Result |
|---|---:|
| Low touches -7% within 20 sessions, all windows | **8%** (every hit came in the 2025-04 tariff shock) |
| Same, when RV20 was within ±25% of today's 21.3% (n = 178) | **0%** |
| Driftless GBM barrier estimate at RV20 (RV60) | 22% (18%) |
| +15% rule target touched within 20 sessions | **0%** |
| -7% / +4% (about 192.3 from 185): target first / stop first / neither | 45% / 8% / 47% |
| -7% / +2.5% (about 189.7): target first / stop first / neither | 64% / 8% / 28% |
| -3% / +4% (structural stop about 179.6 from 185): target first / stop first / neither | 42% / 35% / 23% |

Inference: for XLV the 7% rule stop almost never triggers; the empirical rate is below the GBM estimate because XLV pullbacks have mean-reverted in this sample. That makes it a disaster stop, not the real invalidation. The +15% rule target is unreachable in a 20-session hold, so the exit has to be structural (189.7-192.3) or time-based.

## 5. Tone (news annotations, `security:XLV`, 11-08 to 12-08)

There are 6 stories. Two are bullish (12-01 low-volatility sector piece; 11-10 Samco "accumulate 182-188"), three are neutral (11-30 Fool; 11-13 Fool/AOL, a duplicate on forward P/E above 22) and one is bearish (11-17 UNH / Break Up Big Medicine Act / CMS CRUSH rule). There has been nothing new since 12-01, so the sample is too small and stale to call a tone. No dated XLV catalyst falls in the window. The macro events (FOMC, CPI, shutdown) affect it at a beta of about 0.3.

## 6. Trade math

| Entry | Structural stop (close < 179.9) | Rule stop (7%) | T1 189.66 | T2 192.3 | R:R vs structural stop |
|---|---|---:|---:|---:|---|
| 185.2 (live) | 5.3 = 1.56 ATR | 172.2 | +4.5 | +7.1 | 0.84 / 1.34 |
| 184.3 (SMA20 limit) | 4.4 = 1.30 ATR | 171.4 | +5.4 | +8.0 | 1.22 / 1.82 |
| 183.0 (lower zone) | 3.1 = 0.91 ATR | 170.2 | +6.7 | +9.3 | 2.15 / 3.0 |

## Verdict

**Yes, conditional on the price.** It is the better quant setup of the two.

- **Entry zone.** A limit at 183.0-184.5, at the SMA20 and the 12-02 to 12-04 shelf. At the live 185.2, the R:R to 189.66 is below 1.
- **Invalidation.** A daily close below 179.9, which is under the 12-01 low of 180.56 and close to the SMA50 of 179.39. The 7% rule stop (about 171) is a backstop only; historically it was hit about 8% of the time, and 0% at similar volatility.
- **Targets.** 189.66, then 192.3. The 15% rule target is not realistic within 20 sessions.
- **Why it fits.** Beta is 0.30, so it carries little FOMC and CPI exposure, and 3m relative strength is +16.9pp.
- **Risks.** The MACD is below signal and momentum is flat, so it may just drift sideways inside 180.5-186.5 for the holding period. The forward P/E above 22 limits upside.
