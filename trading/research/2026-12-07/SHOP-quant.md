# SHOP, Quant Research, 2026-12-07 (Mon)

Research only. No Robinhood or order tool was called.

**Data.** Daily bars come from Tauric `get_security_history` (`split_dividend_adjusted`), covering 2025-12-08 to 2026-12-04. That is 250 sessions with `stale:false`; the 12-04 bar is `unsettled` but `session_complete`. Intraday bars are 15m from the same tool, 2026-12-07 14:30-15:00Z (09:30-10:00 ET, two bars). Indicators come from Tauric `get_security_technicals`, through 2026-12-04. News comes from Tauric `list_news` (`security:SHOP`, from 2026-11-07, collapsed to stories, two pages). Insider data comes from Tauric `list_security_insider_transactions`. Everything was computed with `python3 -I`. My SMA20/50, RSI, MACD and ATR match the Tauric technicals.

**Window caveat.** The "1y" window starts 2025-12-08, one session short of a full calendar year, because of the API's 366-day limit.

## 1. Returns (close to close; benchmark SPY over the same dates)

| Window | Dates | SHOP | SPY | Rel. |
|---|---|---:|---:|---:|
| 1w | 11-27 to 12-04 | -0.08% | -0.03% | 0.0pp |
| 1m | 11-04 to 12-04 | -7.42% | -5.05% | -2.4pp |
| 3m | 09-04 to 12-04 | -2.36% | -5.23% | +2.9pp |
| 6m | 06-05 to 12-04 | +29.33% | -0.78% | +30.1pp |
| ~1y | 2025-12-08 to 12-04 | -10.57% | +7.65% | -18.2pp |

The 1y closing high was 179.22 on 2026-10-12. The 12-04 close of 141.67 was -21.0% below it. At today's 155.66 (10:00 ET), SHOP is -13.1% below that high. The 1y closing low was 95.40 on 2026-05-13.

## 2. Risk

- **Realized volatility (annualized).** 58.6% over 20d (11-06 to 12-04), 57.1% over 60d, 60.4% over ~1y. That is about 3x XLV and about 3.7% per day (roughly 5.7 points at 155).
- **Max drawdown (closes, ~1y).** -44.16%, from the peak on 2025-12-26 (170.83) to the trough on 2026-05-13 (95.40). It recovered on 2026-10-09, 102 sessions after the trough. A second drawdown since then ran from 179.22 (10-12) to 123.72 (11-20), which is -31.0% in 28 sessions.
- **Largest daily moves (~1y).** Down days: -15.6% (05-05), -9.8% (02-03), -8.7% (11-03, Q3 print), -8.6% (01-30), -7.6% (09-08). Up days: +17.0% (08-05, Q2 print), +11.5% (07-27), +8.6% (11-23), +8.3% (04-15), +7.9% (05-28). Today's roughly +9.9% would rank about third-largest up day in the year.
- **ATR(14), Wilder.** 7.98, or 5.63% of the close, at 12-04. Tauric reports 7.97; ATR(5) is 7.02.
- **Beta and correlation vs SPY (daily log returns, dates aligned).** Over 60d (09-10 to 12-04), beta is 1.81 and correlation 0.65. Over ~1y, beta is 1.69 and correlation 0.42. The stock has become more index-sensitive in the last quarter. That matters with FOMC on 12-09, CPI on 12-10 and shutdown risk on 12-12.

## 3. Technicals at 12-04 and their path

- **Levels.** Close 141.67. SMA20 141.01, SMA50 153.68, SMA200 131.49. Price is above SMA20 and SMA200 and below SMA50. EMA10 is 139.87. The Ichimoku cloud spans 152.46-165.13, with the base line at 145.69. Bollinger bands: 126.62 / 141.01 / 155.40.
- **RSI(14) at 47.6.** In the window since 09-01, it peaked at 76.9 on 10-12 and bottomed at 28.4 on 11-20, which was oversold. Crossings: 10-30 down through 50; 11-20 down through 30; 11-23 back up through 30. It has not crossed back above 50 since 10-30. Inference: today's move very likely takes it above 50.
- **MACD -3.83 vs signal -4.96.** A bull cross fired on 12-01, below zero, and the histogram is +1.13. Before that: a bear cross on 10-22 near the top (MACD 7.89), and a bull cross on 09-22, which started the September-October leg from about 128 to 179.
- **Price vs moving averages.** Price closed below SMA50 on 11-03 and briefly above it on 11-04 (153.03 close vs SMA50 152.75). It fell back below on 11-05 and has stayed below since. Price whipsawed around SMA20 on 12-02, 12-03 and 12-04.
- **Other indicators.** ADX is 38.6, which is a strong trend reading. Inference: that reflects the late October to November decline, since the DI split is not provided. Stochastic %K is 80.5 vs %D 68.1. MFI is 34.1. PVO is -5.9: volume dried up on the bounce, with the 12-04 volume of 5.63M only 0.70x the 50d average of 8.06M (20d average 6.93M).

## 4. Today's gap: will it hold?

**Today so far (15m bars, 14:30-15:00Z).**

| | Value | In ATR terms |
|---|---|---|
| Prior close | 141.67 | |
| Open | 149.00 | gap +7.33 (+5.2%) = 0.92 ATR |
| 09:30 bar | 148.48-153.60, close 153.43 | volume null in feed |
| 09:45 bar | 152.92-155.73, close 155.66 | 785,655 shares |
| Move vs prior close at 10:00 ET | +13.99 (+9.9%) | 1.75 ATR |

Price is already above the 50d (153.68), the 11-04 high (153.72) and the 11-09 high (152.59). It has entered the Ichimoku cloud (152.46-165.13). The next overhead levels are 160.88 (11-02 high), 161.9-162.1 (10-30 open and high), then 165-168 (the 10-22 to 10-29 closes, with cloud top 165.13).

**Evidence for holding.**
- The stock opened low in its range and drove higher. It is closing the first 30 minutes at the session high, with no fade so far.
- The 09:45 bar's 786k shares is about 2.5x an even-paced 15m share of the 50d average (8.06M/26 ≈ 310k). Inference: opening bars always run heavy, so the true relative volume is lower than that ratio suggests. Full-day volume is unknown.
- **Catalyst.** BFCM totals were published 2026-12-06: $18.1B, +24% y/y (smallbiztrends, everything-pr; both bullish annotations). That compares with the Black Friday-only $7.6B (+21%), which sold off 11-30 (-3.5% close; aol "Why Shopify Stock Is Down Today", bearish). Inference: the weekend total eased the "slowing BFCM share" worry Deutsche Bank raised (thesis risk r4).
- The RSI and MACD turn was already in place before the gap: MACD bull cross on 12-01, RSI recovering from 28.4.

**Evidence against holding.**
- **Gap history.** In the last 63 sessions (09-08 to 12-04) there were 5 gap-ups of 3% or more. Three of them traded back to the prior close within 10 sessions:
  - 09-11 (+3.3%), filled 09-21.
  - 09-22 (+4.8%), filled the next day.
  - 11-27 (+4.2%, a BFCM-driven gap), filled the next session.
  - The two that did not fill were 10-06 (+3.7%) and 11-23 (+9.5%).
  - The sample is small (n=5), so this only limits the finding. It says that roughly half of SHOP gaps get tested quickly.
- **Into resistance.** The move runs straight into the SMA50 and the 11-04 high, which is where the 11-04 rally reversed the next day (11-05: -6.1%, low 137.70).
- **Momentum already spent.** A 1.75-ATR day leaves little room before 160.9-162 (about 0.7 ATR above).
- **Macro.** It is high beta (1.8) going into FOMC on 12-09 and CPI on 12-10.

**Judgment (inference).** Partial hold is likely. A close above 153.7 would be constructive, but the history and the resistance stack make a retest of 148-150 (today's open and the 11-06 to 11-11 closes) within days quite plausible. A full fill to 141.67 would invalidate the move.

## 5. Tone and positioning

- **News.** There are 20 stories for `security:SHOP`, which are the most recent 20 in the 30-day window and span 11-28 to 12-06: 9 bullish, 6 neutral, 3 mixed, 2 bearish. Both bearish stories are from 11-30 (the Black Friday growth slowdown). Every story since 12-01 is bullish or neutral, including Morgan Stanley Overweight with a PT of $192 (12-01/12-03) and the 12-06 BFCM total. The tone is net bullish, though the sample is short and the stories are all about the same event.
- **Insiders.** `list_security_insider_transactions` returned 0 Form 4 rows from 2025-12-06 onward, with `coverage.complete:true`. Inference: Shopify is a Canadian foreign private issuer whose insiders report on SEDI, not Form 4, so the empty result carries no signal either way.

## 6. Trade math (sweep levels: entry 146-150 or hold above 154; stop 137.0; targets 162, then 165-168)

| Plan | Entry | Stop | Risk | T1 162 | T2 ~166.5 (168) | R/R T1 / T2 |
|---|---|---|---|---|---|---|
| A: pullback | 148.0 | close < 137.0 | 11.0 = 1.38 ATR | +14.0 | +18.5 (+20) | **1.27 / 1.68 (1.8)** |
| A': deeper pullback | 146.0 | close < 137.0 | 9.0 = 1.13 ATR | +16.0 | +20.5 | 1.8 / 2.3 |
| B: confirmed hold | ~154.5 (after a close ≥154) | close < 147.5 (below today's low 148.48 and the 11-06 to 11-11 closes) | 7.0 = 0.88 ATR | +7.5 | +12 (+13.5) | 1.07 / 1.7 (1.9) |
| Chase now | 155.7 | 137.0 | 18.7 = 2.34 ATR | +6.3 | +10.8 | **0.34 / 0.58** |

- **Plan A stop.** 137.0 is below the 12-03 low (137.53) and below SMA20 (141.01). It is a structurally sound level, but it is only 1.4 ATR away, which is about 2.4 daily sigma.
- **Plan B stop.** The stop is less than 1 ATR away, so expect noise stop-outs; daily sigma is about 5.7 points. Inference: use it only with smaller size.
- **Targets.** The 10-30 breakdown high (162.1) is the first real supply. Inference: 162 is a reasonable T1, about 1σ over 2-3 weeks from 148 on 20d vol, where a 10-session 1σ move is about ±11.7%.

## Verdict

**Not an entry at today's price; a conditional buy.**

- **Do not chase.** At about 155.7 the R/R to 162 is about 0.3.
- **Preferred plan (A).** Use a limit at 146-150, with a 148 mid. That level is today's opening print and the 11-06 to 11-11 closing shelf.
- **Invalidation.** A daily close below 137.0, which is below the 12-03 low of 137.53 and the 20d. A full gap fill to 141.67 is the early warning.
- **Targets.** T1 is 162 (the 10-30 high). T2 is 165-168 (cloud top 165.13, the 10-22 to 10-29 closes).
- **R/R.** About 1.3 to T1 and about 1.7 to T2 from 148; about 1.8 / 2.3 from 146.
- **Alternative plan (B).** If SHOP closes at or above 154 today and holds 12-08, enter around 154.5 with a stop at a close below 147.5, for a R/R of about 1.1 / 1.7.
- **Sizing.** Use half size of XLV or less. SHOP has 3x the volatility and 6x the beta, and FOMC and CPI land on 12-09 and 12-10.
