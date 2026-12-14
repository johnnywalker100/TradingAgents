# 01 — Market & macro, 2026-12-14 (Monday)

Written about 09:40 ET, intraday. Prices come from the Robinhood quotes at 14:35Z unless another source is named.

## Session so far (intraday, 2026-12-14)
| Instrument | Last (09:35 ET) | Prev close (12-11) | Change |
|---|---:|---:|---:|
| SPY | 708.82 | 705.29 | +0.50% |
| QQQ | 645.34 | 640.57 | +0.74% |
| IWM | 264.52 | 263.25 | +0.48% |

- Sector rotation (Tauric `get_equity_sector_rotation`, session 2026-12-14, 14:35Z): **signal risk_on**, spread 1.65 pts.
  Leaders: XLK +1.09%, XLY +0.75%, XLU +0.67%. Laggards: XLV −0.56%, XLB −0.22%, XLP −0.16%.
  This is the first 5 minutes of a rebound session, not a trend.
- Top gainers (Tauric `get_equity_movers`, 2026-12-14): an AI-hardware/optical bounce, with COHR +6.3%, MRVL +6.3%,
  SNDK +6.2%, ANET +6.1% and LITE +6.0%. These are oversold names bouncing, high-beta, and come the day ORCL reports (after the close).

## What happened last week (Tauric market digest, generated 2026-12-14 07:36Z; Tauric's own summary)
- **The Fed hiked 25 bp on 12-09** to 4.00–4.25% (12-0 vote) and signalled two more hikes in 2027. November CPI was +3.7% y/y.
- The S&P 500 fell about 2.9% on 12-10 and the Dow fell 1,586 points. Causes: the hike, hot CPI, and AI-financing fears
  (Nscale paused its West Virginia campus; NVDA filed late with an export-law fines warning; Huang testified before House Intel).
- NVDA is down about 47% from its 52-week high, near $126 (digest; close on 12-10). MSFT lost about 3.6% on 12-10 because of an IIS zero-day, followed by a global outage on 12-11.
- **Shutdown averted:** the Senate passed the House CR late on 12-11, funding the government through 2027-03-19, and Trump said he would sign it
  (Tauric news art_2BTm, newser, 2026-12-12; art_2BDi cloture 85-14). The data calendar is intact.
- US–China truce extension announced by Trump on 12-10; Xi to meet Trump at G20 in Doral **12-14/15** (digest).

## Macro & cross-asset
| Gauge | Value | Date | Source |
|---|---:|---|---|
| Fed funds effective | 4.14% | 2026-12-10 | Tauric central_bank_rates |
| ECB deposit | 2.50% | 2026-12-14 | Tauric central_bank_rates |
| UST 2Y / 10Y / 30Y | 4.78 / 4.93 / 5.30% | 2026-12-10 | Tauric yield_curve |
| 10Y yield index (live) | 4.871% (−1.2 bp) | 2026-12-14 14:20Z | Tauric cross_asset |
| 2s10s | +15 bp (computed) | 2026-12-10 | from curve |
| VIX spot | 23.32 | 2026-12-14 14:20Z | Tauric cross_asset |
| VIX term structure | contango, slope 0.97 (VIX 23.25 vs VIX3M 24.22) | 2026-12-11 | Tauric vol term structure |
| VIX9D | 23.29 (from 28.34) | 2026-12-11 | Tauric |
| DXY | 105.74 (at its 52-week high of 105.84) | 2026-12-14 | Tauric cross_asset |
| Gold / WTI | 3,722 / 77.67 | 2026-12-14 | Tauric cross_asset |
| HY OAS: BB / B / CCC | 2.27 / 4.17 / 13.81 | 2026-12-10 | Tauric credit_spreads |
| BBB OAS | 1.21 | 2026-12-10 | Tauric credit_spreads |
| Q3 real GDP | 4.3% saar | 2026-Q3 | Tauric SPY report (macro inputs) |
| Unemployment / claims | 4.0% (Nov) / 193k (w/e 12-05) | — | Tauric SPY report |
| Core PCE | 3.3% y/y (Oct) | — | Tauric IWM report citing zerohedge 2026-11-29 |

My read (inference): growth is strong and inflation is too hot, so the Fed is hiking into strength. Long-end yields near 5% are the
main valuation headwind. Credit is not stressed: investment grade is tight and CCC is wide but not blowing out. Vol is elevated, though the curve is in contango,
so this is not panic.

## Index technicals (Tauric daily reports, data_session 2026-12-11, prepared_for 2026-12-14, not stale)
| ETF | Close 12-11 | vs 50d | vs 200d | RSI14 | Off 52w high | Tauric 12-mo stance |
|---|---:|---:|---:|---:|---:|---|
| SPY | 705.36 | −5.8% (748.92) | −3.8% (733.24) | 36.8 | −9.5% | neutral |
| QQQ | 640.57 | −7.0% (688.70) | −6.5% (685.27) | 43.0 | −15.7% | neutral |
| IWM | 263.30 | −4.2% (274.97) | −5.7% (279.30) | n/a | −13.5% | neutral |

- SPY: MFI(6) 11.2, 75-session z-score −2.36, close near the lower Bollinger band (695.77), so it is short-term **oversold** (Tauric SPY report).
- QQQ: 50 EMA falling, PVO negative, short interest 11% of shares outstanding (Tauric QQQ report citing news of 2026-11-18).
  Index flows: Anthropic joins the Nasdaq-100 on 12-21, which means about $12.7B of forced buying (JPM via Tauric).
- All three Tauric 12-month stances are **neutral** (−10% to +10%). That is Tauric's opinion; I treat it as context.

## Catalysts in the next 2 weeks
| Date | Event | Source |
|---|---|---|
| Mon 12-14 (AMC) | **Oracle earnings**: AI capex and financing read-through | CNBC art_2CEC, BNN art_2CAx |
| 12-14/15 | G20 Doral; Xi–Trump meeting on the truce extension | Tauric digest |
| Tue 12-15 | **US PPI (Nov)**, housing starts / existing home sales | BNN art_2DlY, art_2CAx |
| Wed 12-16 | **US retail sales (Nov)**, consensus flat (core −0.1%) | investinglive art_2D59 |
| Thu 12-17 | **Micron earnings (AMC)**, ECB (expected +25 bp to 2.75%), BoE (70% odds of +25 bp) | art_2CEC, art_2D59 |
| Fri 12-18 | **BoJ** (expected +25 bp to 1.50%), quad witching | art_2D59 / calendar |
| Mon 12-21 | Anthropic added to the Nasdaq-100 (index buying) | Tauric QQQ report |
| late Dec | PCE (Nov) date not confirmed in sources; holiday-thin liquidity | — |

Global tightening is in sync this week (ECB, BoE and BoJ all expected to hike). With DXY at a 52-week high, that is a headwind for risk.

## Verdict
**risk-off** for opening new 1–4 week long swing trades today. SPY, QQQ and IWM are all below their 50- and 200-day averages. The Fed has just hiked and signalled more.
Global central banks are hiking this week, AI-financing stress is live, and three event risks (ORCL tonight, PPI/retail Tue–Wed, MU Thu) land inside the first
four sessions of any new trade. Offsetting this, SPY is short-term oversold (MFI 11, z −2.4) and today is bouncing with a risk-on rotation,
so bounces can be violent. That argues against new shorts or puts at these levels too. The bar for any new long is very high: it needs relative strength,
a stock above its own rising 50-day, and no event inside the window. Sitting in cash is the default.
