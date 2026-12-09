# 02 - ETF sweep (2026-12-09, New York)

Run context: paper mode, market open, FOMC decision 14:00 ET today, November CPI Thu 12-10, possible government shutdown from 12-12.

Sources (all Tauric MCP, retrieved 2026-12-09):
- Stance / drivers / risks: `get_security_research`. Every report has data_session 2026-12-08 and prepared_for 2026-12-09, generated 10:36-10:43Z. The research payload has no `stale` key (freshness through 2026-12-08). `get_security_history` freshness.stale = false for all.
- Catalysts: `get_security_thesis` (the generation date of each thesis is listed below).
- Close, SMA20 (= Bollinger middle), SMA50/200, RSI14, MACD/signal, ADX, ATR14: `get_security_technicals`, through 2026-12-08.
- 1m/3m returns, RS vs SPY, 20-day high/low, support/resistance: computed from `get_security_history` 1d bars. 1m = close vs 2026-11-06, which is 21 sessions back. 3m = close vs 2026-09-09, which is 63 sessions back. The 20-day window runs 2026-11-10 to 2026-12-08. SPY returns are -1.49% over 1m and -4.75% over 3m.
- Dividends/earnings: `get_security_calendar` returned `earnings: null` (ETF) and an empty `dividends` list for all nine. No ex-date was stated. In the Tauric report market data, last year's December ex-dates were 2025-12-22 (SPY sector SPDRs, QQQ) and 2025-12-16 (IWM). That date pattern is an inference and is **not confirmed**.
- Intraday prices at 14:45Z come from the main session's quotes, not from Tauric.

Raw extracts: `raw/sweep-etfs.json`, `raw/<SYM>-tauric-report.md` (condensed excerpt), `raw/<SYM>-tauric-thesis.md`.

## Table

| Sym | Tauric 12-month opinion | Report data_session / prepared_for | Stale? | Key drivers (report) | Key risks (report) | Upcoming catalysts (thesis, gen. date) | Next earnings / div |
|---|---|---|---|---|---|---|---|
| SPY | neutral | 12-08 / 12-09 | no | Record ETF inflows; GDP 4.3%; fwd P/E 19 (low since 2023); MACD improving | Dec hike to 4.00-4.25%; 10Y 5.01%; CAPE 40; NVDA 7.6%; Sec.301 tariffs; shutdown 12-12 | FOMC 12-09; CPI 12-10; shutdown 12-12 (thesis 12-08) | n/a; no ex-date stated (Dec 2025 ex was 12-22) |
| QQQ | **positive** | 12-08 / 12-09 | no | Fwd P/E 17.5 (low since 2016); Nasdaq EPS +44%/+26% est.; record $19B Nov inflows; extreme-fear readings | Hawkish Fed (50bp talk); AI capex; chips concentration; SI 11%; NVDA material weakness; SpaceX lockup | FOMC 12-09; Anthropic joins NDX 12-21; NVDA 10-Q due (thesis 12-07) | n/a; none stated |
| IWM | neutral | 12-08 / 12-09 | no | R2000 EPS to outpace S&P; rotation out of AI megacaps | 94% hike odds; core PCE 3.3%; Tudor $8.75B puts; China tariffs to 40% | Dec FOMC (thesis 12-01) | n/a; none stated (Dec 2025 ex was 12-16) |
| XLK | neutral | 12-08 / 12-09 | no | Fwd P/E ~20 reset; rebound history after 6% drops | AI capex slowdown; NVDA governance/CreditWatch/export halt; 10Y 5.01% | Dec FOMC; NVDA call w/o Huang (undated) (thesis 12-04) | n/a; none stated |
| XLF | neutral | 12-08 / 12-09 | no | Higher rates help insurers; GDP/labor solid | Tepid loan demand; 83% bank execs pessimistic; HY spread / rate shock | none listed (thesis 12-03) | n/a; none stated |
| XLE | neutral | 12-08 / 12-09 | no | Energy EPS expectations; data-center gas demand; 2.43% yield | WTI reset after midterms; EIA ~$80 2027; put-heavy flow; weak ADX | only past/undated items (thesis 11-18, dated) | n/a; none stated |
| XLV | neutral | 12-08 / 12-09 | no | Defensive rotation, +19% YTD; lower vol; rising 10/50 EMA | Fwd P/E ~22; Break Up Big Medicine Act / CMS CRUSH (UNH); near 52w high | only past items (thesis 12-02) | n/a; none stated |
| XLB | neutral | 12-08 / 12-09 | no | GDP 4.3%, capacity util. 76.8%; 10d ROC positive; 1.69% yield | Long-end rates; Fed tightening; weak volume; thin news (1 article/30d) | none listed (thesis 10-12, **old**) | n/a; none stated |
| XLI | neutral | 12-08 / 12-09 | no | >$877M one-sided creations late Nov; RTX $340B backlog | Below 50/200d; top-10 = 36.5%; rate sensitivity; flow reversal | RTX (past, undated) (thesis 11-30) | n/a; none stated |

## Short-term (1-4 week) technical read

Technicals are from `get_security_technicals` through 2026-12-08. History-derived figures are from `get_security_history` through 2026-12-08. RS is in percentage points vs SPY.

| Sym | Close 12-08 | vs SMA20 / 50 / 200 | RSI14 | MACD vs signal | ADX | ATR14 | Ret 1m / 3m | RS 1m / 3m | 20d high / low | Support / resistance | 14:45Z today | Read |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SPY | 724.36 | -1.0% / -3.7% / -1.2% | 43.7 | -6.82 > -7.92 (hist +1.10) | 30.8 | 12.43 | -1.49% / -4.75% | base | 763.04 / 686.75 | S 718.9, 695.5 / R 732-733 (SMA20/200), 741.3, 752.1 | 726.38 | Below all three MAs; momentum improving but still a repair. Not a long until 733 is reclaimed after FOMC. |
| QQQ | 649.73 | -1.2% / -6.5% / -5.1% | 44.5 | -10.27 > -12.69 | 20.2 | 17.58 | -0.97% / -9.20% | +0.5 / -4.5 | 695.57 / 606.23 | S 641.3, 607.7 / R 657.7, 675.5, 694.6 | 652.26 | Below all MAs, 3m laggard. Tauric's 12m view is positive but there is no 1-4w trend setup. |
| IWM | 270.49 | -0.7% / -1.9% / -3.1% | 45.5 | -0.98 > -1.51 | 21.2 | 4.91 | -1.16% / -6.69% | +0.3 / -1.9 | 283.72 / 256.32 | S 268.9, 260.8 / R 275.7, 278.3, 283.7 | 272.31 | SMA50 below SMA200, price below both. At SMA20 intraday. No setup. |
| XLK | 159.55 | -2.1% / -10.3% / -7.3% | 43.0 | -4.49 > -5.27 | 22.0 | 5.85 | -3.15% / -14.98% | -1.7 / -10.2 | 176.49 / 148.09 | S 156.1, 148.4 / R 163.0, 168.4, 172.2 | 160.18 | Weakest RS. Downtrend intact. Avoid. |
| XLF | 56.37 | -0.9% / +0.5% / +4.4% | 48.0 | -0.04 < +0.04 (hist -0.08) | 5.0 | 0.91 | -1.38% / -0.86% | +0.1 / +3.9 | 59.08 / 54.43 | S 55.8, 54.7, 54.4 / R 56.9, 57.6, 59.2 | 56.76 | Above 50/200d but trendless (ADX 5), MACD below signal. Range 55.8-57.6. No edge. |
| XLE | 62.66 | +0.5% / -2.7% / +4.9% | 47.7 | -0.50 > -0.75 | 12.1 | 1.29 | +1.69% / -3.49% | +3.2 / +1.3 | 64.97 / 59.55 | S 62.3, 61.6, 59.6 / R 64.2-64.4 (SMA50), 65.0 | 62.94 | Good 1m RS, but capped under SMA50 with weak trend and falling volume. Only a long on a close above 64.4. |
| XLV | 185.10 | +0.5% / +3.0% / +14.6% | 55.1 | 0.94 < 1.03 (hist -0.09, flat) | 18.3 | 3.25 | +0.16% / +11.54% | +1.7 / +16.3 | 191.33 / 176.71 | S 184.6, 180.6, 179.7 (SMA50) / R 186.5, 189.7, 191.3 | 185.18 | **Most constructive.** Above all MAs with the best RS. MACD is flat at its signal line. Yesterday's 183.5-184 entry zone was not offered. Stop logic: close below 179.9 (about SMA50). |
| XLB | 51.13 | -0.4% / +0.1% / +0.5% | 47.9 | 0.085 > 0.024 | 9.0 | 0.98 | -1.58% / -0.05% | -0.1 / +4.7 | 53.20 / 48.21 | S 50.8-50.9 (SMA200), 49.4 / R 51.4 (SMA20), 53.0, 53.2 | 51.81 (+1.35%) | Coiling on its MAs. Today's move reclaims SMA20 and EMA10 (51.57). Trendless (ADX 9). **Tentatively constructive** if it holds above 51.4 after FOMC. Target 53.0-53.2. |
| XLI | 166.77 | +0.2% / -0.4% / -3.2% | 49.4 | +0.35 > -0.19 (bull cross) | 13.4 | 3.33 | +2.52% / -2.66% | +4.0 / +2.1 | 173.04 / 155.70 | S 165.0, 159.8 / R 167.4 (SMA50), 172.4 (SMA200), 173.0 | 168.35 (+0.94%) | Best 1m RS. MACD crossed up and price is above SMA50 intraday. Still below the 200d (172.35) and SMA50 is below SMA200. **Emerging setup.** Room to about 172-173. |

## Which have a constructive 1-4 week long setup?

**XLV** is the only clean one. It is above its 20/50/200-day averages, has the strongest RS vs SPY (+1.7pp over 1m, +16.3pp over 3m) and RSI 55 is not stretched. The weakness: MACD is flat at its signal line. Overhead room is limited to about 189.7-191.3, the 52-week closing high and 20-day high. That gives roughly 2.5-3% upside against about 2.9% risk to a stop on a close below 179.9, so the reward/risk is only about 1:1 at today's 185.2. A pullback toward 182-184 would improve it.

**XLI** and **XLB** are secondary, emerging setups.
- XLI has the best 1m RS (+4.0pp), a fresh MACD bull cross and an intraday reclaim of its 50-day. It is still below the 200-day at 172.35.
- XLB is reclaiming its 20-day around 51.4 while sitting on its flat 50/200-day averages. It has a positive MACD but no trend (ADX 9), and Tauric's thesis for it is stale (dated 2026-10-12).

XLE has decent 1m RS but sits capped under its 50-day. SPY, QQQ, IWM and XLK all trade below their 20/50/200-day averages and are not long setups on a 1-4 week view. QQQ is the only positive Tauric 12-month stance in the group.

All of these reads predate the 14:00 ET FOMC decision (a hike is priced) and tomorrow's CPI. Any entry should wait for post-FOMC confirmation, such as the price holding above the cited reclaim level into the close.
