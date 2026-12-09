# XLI, Quant Research, 2026-12-09 (Wed; FOMC 14:00 ET today, CPI Thu 12-10)

Research only (paper mode). No Robinhood or order tool was called.

**Data.**
- Daily bars: Tauric `get_security_history` (1d, `split_dividend_adjusted`, `stale:false`, `complete:true`), 2025-12-09 to 2026-12-08, 251 sessions. The 12-08 bar is `unsettled` but `session_complete`. Saved to `raw/bars-XLI.json`.
- Prior year: 2024-12-09 to 2025-12-08 (`raw/bars-XLI-prior.json`), used only for section 4. It has a small adjustment seam at 2025-12-08/09.
- SPY: the same tool and window.
- Live quote: Tauric `get_security_quote` at **2026-12-09 14:51:14Z (09:51 ET)**: **168.52** (+1.05%). Day so far: open 166.36, high 168.59, low 166.29, volume 0.97M. 52-week range 153.37-188.19.
- News: Tauric `list_news` (`security:XLI`, from 11-29 and from 11-09, collapsed).
- All computations: `python3 -I`. SMAs match the 02-sweep Tauric technicals (SMA200 172.35).

## 1. Returns (through 12-08; SPY same dates)

| Window | Dates | XLI | SPY | Rel. |
|---|---|---:|---:|---:|
| 5d | 12-01 to 12-08 | -1.91% | -1.99% | +0.1pp |
| 1m (21) | 11-06 to 12-08 | +2.52% | -1.49% | **+4.0pp** |
| 3m (63) | 09-09 to 12-08 | -2.66% | -4.75% | +2.1pp |
| 6m (126) | 06-09 to 12-08 | -4.54% | -1.22% | -3.3pp |
| 1y (250) | 2025-12-09 to 12-08 | +10.06% | +7.19% | +2.9pp |

- The 1y closing high was 186.01 (08-14); the 12-08 close is -10.3% below it.
- Live 168.52 vs SPY live +0.30% is another +0.75pp of relative strength today.

## 2. Risk

- **Realized volatility (annualized).** 25.6% over 20d, 21.5% over 60d, 19.2% over 1y. Short-term volatility is elevated after the 11-20 flush.
- **ATR(14), Wilder.** 3.33 (2.00%), down from 3.58 five sessions earlier. A 7% stop is 3.5 ATR away.
- **Max drawdown (1y, closes).** **-15.93%**, from 186.01 (08-14) to 156.37 (11-20). Price has retraced about 35% of that drop.
- **Beta and correlation vs SPY.** Over 60d (09-14 to 12-08): beta 0.87, **correlation 0.83**. Over 1y: beta 0.94, correlation 0.74.
- *Inference:* XLI is mostly an index proxy. Its 1-4 week path will be decided largely by how SPY takes the FOMC and CPI.

## 3. Trend, momentum and levels

| 12-08 | Level | Close 166.77 | Live 168.52 |
|---|---:|---:|---:|
| SMA20 | 166.39 (10d slope -0.19) | +0.23% | +1.28% |
| SMA50 | 167.37 (10d slope -0.37) | -0.36% | +0.69% |
| SMA200 | 172.35 (10d slope -0.30, now falling) | -3.24% | -2.22% |

**Crossings** (last 80 sessions):
- **SMA50 crossed below SMA200 on 10-23 (death cross).** SMA20 has been below SMA50 since 09-02. All three averages are flat to falling.
- Price vs SMA50 has chopped back and forth: above 11-03, below 11-04, above 11-11, below 11-13, **above 12-01, below 12-07**. That is five reversals in six weeks.
- Price closed above SMA20 on 11-30 and has held there since.
- **Rejected at SMA200:** 12-03 high 173.04, 12-04 high 172.35 (exactly the SMA200), then 12-07 -2.2% to 166.91.

**RSI14 / MACD:**
- RSI went 42.5 (11-24), 60.1 (12-03, the peak), 49.4 (12-08).
- MACD bull cross on **11-30**. The histogram peaked at +1.07 on 12-03 and has faded since: +1.06, +0.77, +0.54. MACD is 0.35 vs signal -0.19.
- MACD crosses in the last 60 sessions: bull 09-23, bear 10-23, bull 10-26, bear 11-06, bull 11-10, bear 11-17, bull 11-30.
- *Inference:* those seven crosses mean MACD signals have been noise here.

**Ranges:**
- 20d and 50d high 173.04 (12-03); 20d and 50d low 155.70 (11-20).
- 12-08 volume 6.50M vs 20d average 8.61M (0.75x). The pullback came on light volume.

**Support and resistance** (fractals over 130 sessions, plus recent bars):

| Type | Level | Dates / reason |
|---|---|---|
| Resistance | **172.35-173.04** | SMA200; 12-03 high; 11-03 high 172.40; 10-06 high 172.34. Rejected 4 times since October. |
| Resistance | 175.3-175.7 | 09-04, 06-04 and 06-09 highs |
| Resistance | 177-178.6 | the July lows / August breakdown area |
| Support | **166.3-167.4** | SMA20 166.39; SMA50 167.37; today's low 166.29; 12-07 low 166.44 |
| Support | **164.1-165.0** | 12-08 low 164.95; 11-27 low 164.12; 10-15 low 164.66 |
| Support | 161.7-163.0 | 11-06 low 161.74; 10-23 low 162.97; 11-23 close 162.47 |
| Support | 155.7-157.4 | 11-20 and 11-25 swing lows |

## 4. Stop-hit vs target probabilities (historical analog, Tauric bars 2024-12-09 to 2026-12-08)

The method is the same as in SHOP-quant section 4: n = 460 overlapping windows of 20 sessions, entries 2025-01-10 to 2026-11-09. "Similar vol" means RV20 within ±25% of today's 26% (only n = 80, mostly the 2025-04 and 2026-03/04 periods).

| Scenario | Stop | Target | T first / S first / Neither (all) | Similar vol | Rough expectancy |
|---|---|---|---|---|---:|
| **168 entry, close <164.0, T 172.35** | -2.38% (close) | +2.59% | 48 / 40 / 12 | 54 / 41 / 5 | +0.3% / +0.4% |
| 168, close <164.0, T 175.3 | -2.38% (close) | +4.35% | 28 / 43 / 29 | 24 / 44 / 32 | +0.5% |
| 168, close <161.7, T 172.35 | -3.75% (close) | +2.59% | 53 / 24 / 23 | 60 / 20 / 20 | +0.4% |
| 168, close <161.7, T 175.3 | -3.75% (close) | +4.35% | 31 / 26 / 43 | 28 / 21 / 51 | +0.5% |
| 168, 7% intraday stop (156.2), T 175.3 | -7.0% (low) | +4.35% | 33 / 12 / 55 | 28 / 16 / 56 | +0.4% |
| 166.5 pullback, close <164.0, T 172.35 | -1.50% (close) | +3.51% | 31 / 56 / 13 | 38 / 58 / 5 | +0.4% |

**Caveats:**
- There are about 23 independent samples; the similar-volatility subset has about 4.
- The analog is unconditional; it does not condition on the death-cross regime.
- A close-based stop can exit below the level.

*Inference:* every variant has a thin positive edge (+0.3% to +0.5% per trade before costs). No stop and target pair stands out.

## 5. Tone (news annotations, `security:XLI`)

- **11-29 to 12-09: 0 stories.** No tone can be read.
- **Widened to 11-09 to 12-09: 5 stories, all neutral.**
  - Four are low-impact flow pieces: XLI "buying sweeps" / creations on 11-12, 11-18, 11-23 and 11-24, of $169-252M each, with zero sells.
  - One medium-impact piece covers RTX's $340B backlog (11-25).
- **Read.** The flow pieces are positioning (creations), not tone. They match the sweep's note of more than $877M in one-sided late-November creations, but they predate the 12-03 rejection.

## 6. Proposed structure and trade math

The stop comes from structure: a **daily close below 164.0**. That is under the 12-08 low (164.95), the 11-27 low (164.12) and the 10-15 low (164.66), about 1.2 ATR below a 168 entry and much tighter than 7%. The alternative is 161.7 (the 11-06 low), which is roomier but worse on R:R.

| Entry | Stop | Risk | T1 172.35 (SMA200) | R:R | T2 175.3 | R:R |
|---|---|---:|---:|---:|---:|---:|
| 166.5 (SMA20 / today's low) | close <164.0 | 2.5 (0.75 ATR) | +5.85 | **2.34** | +8.8 | 3.52 |
| 168.0 | close <164.0 | 4.0 (1.2 ATR) | +4.35 | 1.09 | +7.3 | 1.83 |
| 168.52 (live) | close <164.0 | 4.5 | +3.8 | 0.84 | +6.8 | 1.51 |
| 168.0 | close <161.7 | 6.3 | +4.35 | 0.69 | +7.3 | 1.16 |

## Verdict

**Neutral 1-4 week setup (an emerging bounce inside a downtrend).**

- **For it.** Best 1m RS among the sector ETFs (+4.0pp), a MACD bull cross, and creation flows.
- **Against it.** The SMA50 is below the SMA200 (since 10-23), the SMA200 has rejected price four times (latest 12-03/12-04), the MACD histogram is already fading, and correlation with SPY is 0.83 going into the FOMC and CPI. That makes it a market bet more than a sector edge.
- **If taken:**
  - Entry: limit at **166.3-167.0** (SMA20/SMA50 retest), not 168+.
  - Stop: a daily close below **164.0**; that is -1.5% to -1.8%, well inside the 7% cap.
  - Targets: **172.35** (SMA200), then 173.0, then 175.3.
  - R:R: about **2.3** to T1 and **3.5** to T2 from 166.5; 1.1 / 1.8 from 168.
  - Historical stop-first probability: about 40% for the 168 / 164 / 172.35 version and about 56% for the tight 166.5 version.
- **Upgrade trigger (inference):** a daily close above 173.04 (12-03 high, above SMA200) would turn the structure constructive. Then target 175.3-177.
- **Invalidation.** A daily close below 164.0 loses the 11-27/12-08 lows and makes the 12-03 high a lower high under a falling SMA200.
