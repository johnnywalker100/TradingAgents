# SHOP, Quant Research, 2026-12-09 (Wed; FOMC 14:00 ET today, CPI Thu 12-10)

Research only (paper mode). No Robinhood or order tool was called.

**Data.**
- Daily bars: Tauric `get_security_history` (1d, `split_dividend_adjusted`, `stale:false`, `complete:true`), 2025-12-09 to 2026-12-08, 251 sessions. The 12-08 bar is `unsettled` but `session_complete`. Saved to `raw/bars-SHOP.json`.
- Prior year: 2024-12-09 to 2025-12-08 (250 sessions), saved to `raw/bars-SHOP-prior.json`. Used only for the stop/target statistics in section 4.
- SPY: the same tool and window (`raw/bars-SPY.json`).
- Live quote: Tauric `get_security_quote` at **2026-12-09 14:51:14Z (09:51 ET)**: **154.29** (+2.28% vs 150.85). Day so far: open 150.195, high 154.65, low 150.19, volume 0.73M. 52-week range 94.00-180.88.
- News: Tauric `list_news` (`security:SHOP`, from 2026-11-29T00:00Z, collapsed to stories, 2 pages).
- All computations: `python3 -I`. My SMA20/50/200 and RSI/MACD match the 02-sweep Tauric technicals (140.86 / 153.91 / 131.76; RSI 55.6; MACD -2.00 vs -4.06).

## 1. Returns (close to close, through 12-08; SPY over the same dates)

| Window | Dates | SHOP | SPY | Rel. |
|---|---|---:|---:|---:|
| 5d | 12-01 to 12-08 | +7.08% | -1.99% | +9.1pp |
| 1m (21) | 11-06 to 12-08 | +1.30% | -1.49% | +2.8pp |
| 3m (63) | 09-09 to 12-08 | +18.98% | -4.75% | +23.7pp |
| 6m (126) | 06-09 to 12-08 | +36.61% | -1.22% | +37.8pp |
| 1y (250) | 2025-12-09 to 12-08 | -5.65% | +7.19% | -12.8pp |

- The 1y closing high was 179.22 (10-12); the 12-08 close is -15.8% below it. The 1y closing low was 95.40 (05-13).
- Live 154.29 vs SPY live 726.53 (+0.30%) means another +2.0pp of relative strength today, before the FOMC.

## 2. Risk

- **Realized volatility (annualized, daily log returns).** 59.0% over 20d, 57.1% over 60d, 60.5% over 1y. That is about 3.7% a day, or about 5.7 points at 154.
- **ATR(14), Wilder.** 8.29 at 12-08 (5.49% of the close), down from 8.73 five sessions earlier. A 7% stop is **1.3 ATR** away.
- **Max drawdown (1y, closes).** -44.16%, from 170.83 (2025-12-26) to 95.40 (2026-05-13). The latest leg fell from 179.22 (10-12) to 123.72 (11-20 close), a -31.0% drop.
- **Beta and correlation vs SPY.** Over 60d (09-14 to 12-08): beta 1.79, correlation 0.64. Over 1y: beta 1.67, correlation 0.42.
- *Inference:* a hawkish FOMC today or a hot CPI tomorrow would hit SHOP at about 1.7-1.8x the index move.

## 3. Trend, momentum and levels

| 12-08 | Level | Close 150.85 | Live 154.29 |
|---|---:|---:|---:|
| SMA20 | 140.86 (10d slope -7.33, still falling) | +7.1% | +9.5% |
| SMA50 | 153.91 (10d slope +0.64, flat) | -2.0% | **+0.25%** |
| SMA200 | 131.76 (10d slope +1.09, rising) | +14.5% | +17.1% |

**Crossings** (computed from Tauric bars):
- SMA20 vs SMA50: crossed below 09-25, above 10-08, below again 11-19. SMA20 (140.86) is still 13 points under SMA50.
- SMA200: price closed below it 11-20 and reclaimed it 11-23.
- SMA20: price reclaimed it 12-02, lost it 12-03, regained it 12-04.
- SMA50: the last close above it was 11-04, lost 11-05. **No close above SMA50 since then.** Today's live print is the first trade above it intraday since the failed 12-07 tag (12-07 high 156.24).

**RSI14 / MACD(12,26,9)**, 10-session path:
- RSI went 38.1 (11-24), 46.8 (12-01), 47.6 (12-04), 52.4 (12-07), 55.6 (12-08).
- MACD crossed above its signal on **12-01**. The histogram has widened on every session since: +0.25, +0.74, +0.95, +1.13, +1.57, +2.05. MACD itself is still negative (-2.00), so momentum is improving from a downtrend, not yet a confirmed uptrend.
- Earlier MACD crosses: bull 09-22, bear 10-22.

**Ranges:**
- 20d high 156.24 (12-07), 20d low 122.83 (11-20).
- 50d high 180.88 (10-12), 50d low 122.83 (11-20).
- 12-08 volume 7.02M vs 20d average 7.27M (0.97x). The 12-07 failed-breakout bar ran 14.6M (about 2x).

**Support and resistance** (3-bar fractal pivots over 130 sessions, plus recent bars):

| Type | Level | Dates / reason |
|---|---|---|
| Resistance | **154.3-156.5** | SMA50 153.91; 12-07 high 156.24 (failed breakout, closed 147.02); 08-28 high 156.49; 08-10 high 155.62. This is the zone being tested right now. |
| Resistance | 158.9 | 08-14 high |
| Resistance | **163.3-165.4** | 10-15 low 163.25 and 10-22 low 165.41: old support from the October range, now overhead |
| Resistance | 168-171 | late-October closes |
| Support | **146.2-147.0** | 12-07 low 146.71, 12-08 low 146.20, 12-07 close 147.02. Held twice. |
| Support | 150.2 | today's low, the 12-09 opening gap area |
| Support | **140.9-142.6** | SMA20 140.86; 11-27 high 142.59; 12-02 to 12-04 closes 140.9-142.6 |
| Support | 137.5 | 12-03 low |
| Support | 135.65 | 11-03 low |
| Support | 122.83 | 11-20 swing low |

## 4. Stop-hit vs target probabilities (historical analog, Tauric bars 2024-12-09 to 2026-12-08)

**Method:**
- Enter at every daily close from 2025-01-10 to 2026-11-09 (n = 460 overlapping 20-session windows).
- The stop and target are set as the same percentage distances from entry as the proposed trade.
- Walk forward up to 20 sessions. The stop counts on an intraday low at or below the level ("low") or on a close at or below it ("close"). The target counts on an intraday high.
- A day that hits both is scored as a stop (conservative).
- "Similar vol" keeps the windows whose RV20 at entry was within ±25% of today's 59%.

| Scenario | Stop | Target | Target first / Stop first / Neither (all) | Same, similar vol | Rough expectancy* |
|---|---|---|---|---|---:|
| **A. Breakout entry 156.5** (close >156.3), stop max(140.9, 145.55) = **145.55**, T 165 | -7.0% (low) | +5.43% | 59 / 40 / 1 | 59 / 40 / 1 | +0.4% |
| A, only entries made on a new 20d closing high (n = 64; 41 at similar vol) | -7.0% (low) | +5.43% | **42 / 58 / 0** | 46 / 54 / 0 | **-1.8%** |
| A with T 168 | -7.0% (low) | +7.35% | 52 / 46 / 2 | 51 / 47 / 2 | +0.6% |
| B. Live 154.3, stop 143.5 (7%), T 165 | -7.0% (low) | +6.93% | 53 / 46 / 2 | 52 / 46 / 2 | +0.5% |
| B', stop on a close < 140.9 | -8.68% (close) | +6.93% | 62 / 34 / 4 | 60 / 37 / 3 | +1.3% |
| Rule -7% / +15% | -7.0% (low) | +15% | 31 / 53 / 16 | 29 / 56 / 14 | +0.8% |

\*Expectancy = P(target)·gain − P(stop)·loss + P(neither)·mean timeout return. It is before costs and gaps; a close-based stop can exit below the level.

**Caveats:**
- The windows overlap heavily, so there are only about 23 independent 20-session samples.
- The sample includes the 2025-04 tariff crash and the 2026-02, 2026-05 and 2026-11 earnings gaps. There is no earnings date in the forward window now (next is 2027-02-10 per the sweep).
- The new-high subset is small (64 overlapping windows, about 3-4 independent).

*Inference:* in SHOP's own history, buying a fresh 20-day closing high has been worse than buying a random day. Breakouts reversed more often than they ran, which matches the 12-07 failed breakout. A 7% stop is only 1.3 ATR away and is touched before a +5.4% target about 40-58% of the time.

## 5. Tone (news annotations, `security:SHOP`, 11-29 to 12-09 09:16 ET, 20 stories over 2 pages)

The window is not exhausted (`next_cursor` was non-null; the older items left are from 11-29/11-30).

- **Count.** 11 bullish, 4 neutral, 2 mixed, 3 bearish. Impact: 3 high, 17 medium.
- **Bearish.**
  - 11-30 ×2: Black Friday +21% read as decelerating; Deutsche Bank says it is 4.8% of the Q4 GMV estimate vs 5% a year ago.
  - 12-07 Fool market wrap, which is bearish on the market (NVDA, TSLA, a Fed hike priced) while noting SHOP +7%.
- **Since 12-01, every SHOP-specific story is bullish or neutral:**
  - BFCM $18.1B, +24% (12-06/12-07, plus the 12-09 Fool Breakfast News recap)
  - Meta Muse EU launch with Shop Pay (12-07, high impact)
  - Morgan Stanley's vertical-software top pick, PT $192 (12-01, 12-03)
  - Adobe Cyber Monday record (12-07, high impact)
- **Neutral counterpoints:**
  - AI agents placed about 0.02% of revenue (12-07 SEJ)
  - Stripe agentic orders about $20M (12-02)
  - a DASH vs SHOP comparison (12-08)
- **Read.** Net bullish, but the sample is small and concentrated in one BFCM/agentic-AI cluster. It is largely the same news set that produced the 12-07 gap-and-fade.

## 6. Trade math

| Entry | Stop | Risk | T1 | Reward / R:R | T2 | Reward / R:R |
|---|---|---:|---:|---|---:|---|
| 154.3 (live) | 143.5 (7%) | 10.8 (1.3 ATR) | 165 | 10.7 / **0.99** | 168 | 13.7 / 1.27 |
| 156.5 (breakout trigger) | 145.55 (7%; tighter than SMA20 140.9) | 10.95 | 165 | 8.5 / **0.78** | 168 | 11.5 / 1.05 |
| 147.5 (support retest) | 140.0 (close below SMA20 140.9, 12-03 low 137.5 as hard) | 7.5 | 156.3 | 8.8 / 1.17 | 165 | 17.5 / **2.33** |

## Verdict

**Neutral 1-4 week setup at today's prices (constructive trend repair, poor entry math).**

- **Why not constructive.** Momentum is improving (MACD cross 12-01, RSI 55.6, RS +23.7pp over 3m, live price above SMA50). But at the breakout trigger the reward to 165 is smaller than the 7% risk (**R:R 0.78**). SHOP's own breakout history scores target-first 42% vs stop-first 58%, and FOMC and CPI land in the first two sessions at beta 1.8.
- **If taken (smallest size, only after the CPI close on 12-10):** entry 156.5-157 on a daily close >156.3 with volume above the 20d average of 7.3M. Stop 145.55 (7%). Targets 165, then 168. R:R 0.78-1.05. Historical stop-first probability 40% (all windows) to 58% (breakout analogs).
- **Preferred alternative (inference):** a limit at 146.5-148.5 on a retest of the 12-07/12-08 lows. Stop on a close below 140.9, T 165, **R:R about 2.3**.
- **Invalidation.** A daily close back below 146.2, the 12-07/12-08 lows, would make the 12-07 and 12-09 pushes two failed breakouts at the SMA50 and point toward 140.9 or lower. A close below 140.9 (SMA20) ends the setup.
