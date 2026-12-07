# XLV, Quant Research, 2026-12-07 (Mon)

Research only. No Robinhood or order tool was called.

**Data.** Daily bars come from Tauric `get_security_history` (`split_dividend_adjusted`), covering 2025-12-08 to 2026-12-04. That is 250 sessions with `stale:false`; the 12-04 bar is `unsettled` but `session_complete`. Intraday bars are 15m from the same tool, 2026-12-07 14:30-15:00Z (09:30-10:00 ET, two bars). Indicators come from Tauric `get_security_technicals`, through 2026-12-04. News comes from Tauric `list_news` (`security:XLV`, from 2026-11-07, collapsed to stories). Everything was computed with `python3 -I` on closes rounded to 2dp. My SMA20/50, RSI, MACD and ATR match the Tauric technicals to within 0.01.

**Window caveat.** The "1y" window starts 2025-12-08. The API window limit of 366 days put it one session short of a full calendar year.

## 1. Returns (close to close; benchmark SPY over the same dates)

| Window | Dates | XLV | SPY | Rel. |
|---|---|---:|---:|---:|
| 1w | 11-27 to 12-04 | +0.63% | -0.03% | +0.7pp |
| 1m | 11-04 to 12-04 | -2.27% | -5.05% | +2.8pp |
| 3m | 09-04 to 12-04 | +8.52% | -5.23% | +13.8pp |
| 6m | 06-05 to 12-04 | +22.14% | -0.78% | +22.9pp |
| ~1y | 2025-12-08 to 12-04 | +24.45% | +7.65% | +16.8pp |

The 1m base is the 11-04 close of 189.66, which is the 1y closing high, so the 1m figure is depressed. The 12-04 close of 185.36 is -2.3% below that high. The 1y closing low was 141.67 on 2026-04-29.

## 2. Risk

- **Realized volatility (annualized, daily log returns).** 21.2% over 20d (11-06 to 12-04), 19.3% over 60d, 17.3% over ~1y. Short-term vol is running above the 1y norm.
- **Max drawdown (closes, ~1y).** -10.47%, from the peak on 2026-02-27 (158.24) to the trough on 2026-04-29 (141.67). It recovered on 2026-06-26, 40 sessions after the trough.
- **Current pullback.** From 189.66 on 11-04 to a low close of 177.24 on 11-20 was -6.5%. The intraday low was 176.71 on 11-20.
- **Largest daily moves (~1y).** Down days: -2.52% (09-08), -2.50% (11-05), -2.20% (11-18), -2.05% (11-19), -2.00% (03-05). Up days: +3.51% (08-19), +3.08% (06-04), +3.06% (11-04), +3.03% (06-26), +2.95% (11-24). Four of the ten largest moves in the year came in November. That fits the rise in 20d vol.
- **ATR(14), Wilder.** 3.49, or 1.88% of the close, at 12-04. Tauric reports 3.50.
- **Beta and correlation vs SPY (daily log returns, dates aligned).** Over 60d (09-10 to 12-04), beta is 0.29 and correlation 0.31. Over ~1y, beta is 0.27 and correlation 0.23. XLV has traded largely independently of the index. That matters in a week with FOMC on 12-09 and CPI on 12-10.

## 3. Technicals at 12-04 and their path

- **Levels.** Close 185.36. SMA20 184.22, SMA50 179.10, SMA200 161.28. Price is above all three, and SMA50 is above SMA200. The Ichimoku cloud sits at 173.37-176.24, well below price. The base line is 184.52.
- **RSI(14) at 55.7.** In the window since 09-01, it peaked at 76.7 on 11-04 (overbought) and bottomed at 40.7 on 11-20. Recent crossings: 11-05 down through 70; 11-18 down through 50; 11-24 up through 50; 12-01 down through 50; 12-02 up through 50. RSI is oscillating around 50 with no fresh trend.
- **MACD 0.78 vs signal 1.09.** The bear cross on 11-16 is still in force. The histogram is -0.31. Earlier crossings: bull on 10-09, which started the October-November leg up; bear on 10-01; bull on 09-25.
- **Price vs SMA20.** Price closed below SMA20 on 11-18, above it on 11-24, below on 11-25 and above again on 12-04 (SMA20 184.22). That is a whipsaw around the 20d. The SMA50 has not been lost since it was reclaimed on 10-09.
- **ADX 15.1.** The trend is weak. Stochastic %K is 71.9 vs %D 59.4, CCI 77, MFI 43.7. Bollinger bands: 176.90 / 184.22 / 191.54.
- **Volume.** The 12-04 volume was 10.85M, against a 20d average of 12.11M and a 50d average of 10.92M. The heavy-volume days were 11-18 to 11-20 (18-19M), which were selling into the drawdown.
- **Today (12-07, first 30 min).** It opened 186.25, gapping +0.48%, or 0.25 ATR. The range so far is 185.03-186.44, and it is at 186.30 as of 15:00Z, just above the 12-04 high of 186.20. The second 15m bar traded 254k shares; the first bar's volume is null in the feed.

## 4. Tone (news annotations, `security:XLV`, 11-07 to 12-07)

There are 6 stories: 2 bullish (12-01 low-vol sector piece; 11-10 Samco "accumulate 182-188"), 3 neutral (11-30 Fool; 11-13 Fool/AOL, a duplicate of the forward P/E ~22 story) and 1 bearish (11-17 UNH / Break Up Big Medicine Act / CMS "CRUSH" rule). The sample is too small to call a tone. The only bearish item is regulatory and specific to UNH, which is 6.57% of the fund according to that article. No dated XLV catalyst falls inside the 1-4 week window.

## 5. Trade math (from the sweep's levels)

The sweep proposes an entry zone of 182.5-185.5, a daily-close stop below 179.9, and targets of 190.2 then 192.3.

| Entry | Risk to 179.9 | Reward to 190.2 | Reward to 192.3 | R/R T1 / T2 |
|---|---|---|---|---|
| 184.0 (zone mid, ~SMA20) | 4.1 = 1.17 ATR | 6.2 = 1.78 ATR | 8.3 = 2.38 ATR | **1.5 / 2.0** |
| 183.0 (lower zone) | 3.1 = 0.89 ATR | 7.2 | 9.3 | 2.3 / 3.0 |
| 186.3 (market, 10:00 ET) | 6.4 = 1.83 ATR | 3.9 | 6.0 | **0.6 / 0.9** |

- **Is the stop placed well?** 179.9 sits below the 12-01 low (180.56) and above SMA50 (179.10). A daily close below it would undo the 11-24 recovery and put price under the swing low. With ATR at 3.49, a 1.2-ATR stop from 184 is reasonable for daily noise: the 20d daily sigma is about 1.34%, or 2.5 points. Because the stop is a close stop, the realized loss can be larger.
- **Is the target in reach?** Inference: on 20d vol, a 1σ move over 10 sessions is about ±4.2% (±7.8 points) and over 20 sessions about ±6.0%. Both targets sit inside a 1σ 2-4 week move from 184.

## Verdict

**Constructive, as a pullback buy rather than at today's price.**

- **Trend.** It is the strongest trend in the sweep: +13.8pp vs SPY over 3m, above every major MA, and a low 0.29 beta.
- **Momentum.** Momentum is neutral, with RSI near 50, a MACD bear cross since 11-16 and ADX 15. Inference: this looks more like a range of about 177-190 inside an uptrend than a fresh breakout.
- **Entry.** Buy at 183.0-185.0 with a limit near 184; the SMA20 is at 184.22. Do not chase above about 186.5. At market (186.3) the R/R is about 0.6 to T1.
- **Invalidation.** A daily close below 179.9, which is below the 12-01 low of 180.56. A close below SMA50 (179.10) would confirm it.
- **Targets.** T1 is 189.7-190.2 (the 11-04 close and high). T2 is 192.3 (the 11-05 high). R/R is about 1.5 to T1 and 2.0 to T2 from 184.
- **Risks.** UNH and Medicare Advantage regulation, which produced the 11-17 to 11-20 drop on heavy volume. A forward P/E of about 22. FOMC on 12-09 and CPI on 12-10 matter less given the low beta.
