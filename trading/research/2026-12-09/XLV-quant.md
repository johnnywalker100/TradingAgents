# XLV, Quant Research, 2026-12-09 (Wed; FOMC 14:00 ET today, CPI Thu 12-10)

Research only (paper mode). No Robinhood or order tool was called.

**Data.**
- Daily bars: Tauric `get_security_history` (1d, `split_dividend_adjusted`, `stale:false`, `complete:true`), 2025-12-09 to 2026-12-08, 251 sessions. The 12-08 bar is `unsettled` but `session_complete`. Saved to `raw/bars-XLV.json`.
- Prior year: 2024-12-09 to 2025-12-08 (`raw/bars-XLV-prior.json`), used only for section 4. It carries a small adjustment-basis seam at 2025-12-08/09.
- SPY: the same tool and window.
- Live quote: Tauric `get_security_quote` at **2026-12-09 14:51:13Z (09:51 ET)**: **185.67** (+0.31%). Day so far: open 184.77, high 185.74, **low 183.375**, volume 1.16M. 52-week range 141.97-192.32.
- News: Tauric `list_news` (`security:XLV`, from 11-29, collapsed).
- All computations: `python3 -I`. SMAs match the 02-sweep Tauric technicals.

## 1. Returns (through 12-08; SPY same dates)

| Window | Dates | XLV | SPY | Rel. |
|---|---|---:|---:|---:|
| 5d | 12-01 to 12-08 | +2.38% | -1.99% | +4.4pp |
| 1m (21) | 11-06 to 12-08 | +0.16% | -1.49% | +1.6pp |
| 3m (63) | 09-09 to 12-08 | +11.54% | -4.75% | +16.3pp |
| 6m (126) | 06-09 to 12-08 | +20.74% | -1.22% | +22.0pp |
| 1y (250) | 2025-12-09 to 12-08 | +25.50% | +7.19% | +18.3pp |

The 1y closing high was 189.66 (11-04); the 12-08 close is -2.4% below it. The 1y intraday high was 192.32 (11-05).

## 2. Risk

- **Realized volatility (annualized).** 20.1% over 20d, 19.1% over 60d, 17.2% over 1y.
- **ATR(14), Wilder.** 3.25 (1.75%), down from 3.49 five sessions earlier.
- **Max drawdown (1y, closes).** -10.47%, from 158.24 (02-27) to 141.67 (04-29). The latest pullback ran from 189.66 (11-04) to 177.24 (11-20), a -6.5% drop.
- **Beta and correlation vs SPY.** Over 60d (09-14 to 12-08): beta 0.30, correlation 0.32. Over 1y: beta 0.26, correlation 0.23.
- *Inference:* the lowest FOMC/CPI sensitivity of the three candidates.

## 3. Trend, momentum and levels

| 12-08 | Level | Close 185.10 | Live 185.67 |
|---|---:|---:|---:|
| SMA20 | 184.09 (10d slope -0.26, flat) | +0.55% | +0.86% |
| SMA50 | 179.67 (10d slope +2.99, rising) | +3.0% | +3.3% |
| SMA200 | 161.58 (10d slope +1.44, rising) | +14.6% | +14.9% |

**Crossings** (last 80 sessions):
- SMA20 crossed above SMA50 on 10-09 and is still above (184.09 vs 179.67).
- Price lost SMA20 on 11-18, briefly reclaimed it 11-24, lost it 11-25, and **reclaimed it 12-04**. It has held above for three closes.
- **No close below SMA50 since 10-08.** The 11-20 low of 176.71 undercut it intraday only.

**RSI14 / MACD:**
- RSI went 55.5 (11-24), 47.5 (12-01, the low), 55.7 (12-04), 55.1 (12-08).
- MACD has been below its signal since the 11-16 bear cross, but the histogram is converging: -1.21 (11-24), -0.75, -0.57, -0.53, -0.31, -0.16, **-0.09** (12-08).
- *Inference:* a bull cross is likely within 1-2 sessions if price holds 185+.

**Ranges:**
- 20d high 191.33 (11-16), 20d low 176.71 (11-20).
- 50d high 192.32 (11-05), 50d low 165.19 (10-08).
- 12-08 volume 9.84M vs 20d average 11.94M (0.82x). Quiet consolidation.

**Support and resistance** (fractals over 130 sessions, plus recent bars):

| Type | Level | Dates / reason |
|---|---|---|
| Resistance | **186.1-186.5** | highs on 12-04 (186.20), 12-07 (186.54) and 12-08 (186.08). Capped three straight sessions. |
| Resistance | **188.9-189.7** | 11-09 to 11-13 closes; 11-04 closing high 189.66 |
| Resistance | **191.3-192.3** | 11-16 high, 11-05 high |
| Support | **183.4-184.6** | SMA20 184.09; 12-04 low 184.18; 12-07 low 184.57; **today's low 183.375, bought back to 185.7 within the first 20 minutes** |
| Support | 181.05-181.9 | 12-02 and 12-03 lows |
| Support | **180.56** | 12-01 swing low |
| Support | 179.7 | SMA50 |
| Support | 176.7-177.1 | 11-20 and 10-28 swing lows |

## 4. Stop-hit vs target probabilities (historical analog, Tauric bars 2024-12-09 to 2026-12-08)

The method is the same as in SHOP-quant section 4: n = 460 overlapping windows of 20 sessions, entries 2025-01-10 to 2026-11-09. "Similar vol" means RV20 within ±25% of today's 20% (n = 207). The stop is close-based ("close < 179.9"); the target is an intraday high.

| Scenario | Stop | Target | T first / S first / Neither (all) | Similar vol | Rough expectancy |
|---|---|---|---|---|---:|
| **184.0 entry**, close <179.9, T 189.7 | -2.23% | +3.10% | 49 / 39 / 12 | **56 / 34 / 11** | +0.7% / +1.0% |
| 185.0 entry, close <179.9, T 189.7 | -2.76% | +2.54% | 60 / 28 / 12 | 66 / 23 / 11 | +0.8% |
| 184.0 entry, close <179.9, T 192.3 | -2.23% | +4.51% | 33 / 41 / 25 | 38 / 37 / 25 | +0.8% |
| 184.0 entry, 7% intraday stop (171.1), T 189.7 | -7.0% | +3.10% | 55 / 8 / 37 | 64 / **0** / 36 | +1.0% |

**Caveats:**
- About 23 independent samples.
- All the 7%-stop hits come from the 2025-04 tariff shock.
- A close-based stop can exit below 179.9.

*Inference:* the structural stop (close < 179.9) is the real risk; it is hit first about 1 time in 3 at similar volatility. The 7% rule stop is a disaster backstop only. A +15% rule target is not reachable in 20 sessions; 0% of windows touched it in yesterday's run of the same test (`2026-12-08/XLV-quant.md`).

## 5. Tone (news annotations, `security:XLV`, 11-29 to 12-09)

There are only 2 stories:
- 12-01 AOL/Fool, "less volatile than energy and tech": bullish, low impact.
- 11-30 Fool, "quadrupled the S&P in 2026": neutral, low impact; it flags midterm-driven pharma/insurer regulatory risk.

Nothing has been published since 12-01. The sample is too small to call a tone.

## 6. Trade math

| Entry | Stop (close <179.9) | Risk | T1 189.7 | R:R | T2 192.3 | R:R |
|---|---:|---:|---:|---:|---:|---:|
| 183.5 | 179.9 | 3.6 (1.1 ATR) | +6.2 | **1.72** | +8.8 | 2.44 |
| 184.0 | 179.9 | 4.1 (1.26 ATR) | +5.7 | **1.39** | +8.3 | 2.02 |
| 185.0 | 179.9 | 5.1 (1.57 ATR) | +4.7 | 0.92 | +7.3 | 1.43 |
| 185.67 (live) | 179.9 | 5.8 | +4.0 | 0.70 | +6.6 | 1.15 |

## Verdict

**Constructive 1-4 week setup, at a limit price only.**

- **Proposed trade.**
  - Entry: limit at **183.5-184.5**. Today's 183.375 low shows the zone trades; it is the SMA20 and 12-04/12-07 shelf.
  - Stop: a daily **close below 179.9** (under the 12-01 low of 180.56 and the SMA50 of 179.67). Hard backstop at 7%.
  - Targets: 189.7, then 192.3.
  - R:R: **1.4-1.7** to T1, about 2.0-2.4 to T2.
  - Historical target-first vs stop-first is 56% vs 34% at similar volatility.
  - Fit: beta 0.30 makes it the least exposed name into the FOMC and CPI.
- **Do not chase.** At or above 185.5 the R:R to 189.7 falls below 1.
- **Invalidation.** A daily close below 179.9, which would be the first close under SMA50 since 10-08 and would break the 12-01 swing low, ends the setup. A softer warning is a close below 183.4 (today's low) on rising volume, or another rejection at 186.5 with the MACD histogram turning back down.
