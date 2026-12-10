# 02 - ETF sweep (2026-12-10, New York)

Run context: paper mode, market open. The Fed hiked 25 bp to 4.00-4.25% on 12-09 (dots show two more hikes in 2027). November CPI came out this morning in line: headline -0.1% m/m and 3.7% y/y, core +0.2% m/m and 2.9% y/y. Government funding runs out Fri 12-11.

Sources (all Tauric MCP, retrieved 2026-12-10 between about 14:40Z and 14:50Z):
- Stance, drivers and risks come from `get_security_research`. Reports for XLK, XLF, XLE, XLV and XLI were fetched now: data_session 2026-12-09, prepared_for 2026-12-10, generated 10:11-10:17Z. Their freshness runs through 2026-12-09, and the payload has no `stale` key. The SPY, QQQ and IWM reports were read earlier today by the main session (neutral, 12-09 / 12-10, not stale) and were not fetched again.
- Catalysts come from `get_security_thesis`, which carries its own generation date. Several theses are older than the report (see the table).
- Technicals come from `get_security_technicals` through 2026-12-09: SMA50/200, RSI14, MACD and signal, ADX, ATR14 and the Bollinger bands. The window has no missing sessions.
- Returns, relative strength, SMA20 and swing levels were computed by this subagent from `get_security_history` daily bars (2026-06-10 to 2026-12-09, `freshness.stale = false`). The recomputed SMA, RSI, MACD and ATR match the technicals tool to 2 dp. 1m = 21 sessions, measured against the 2026-11-09 close. 3m = 63 sessions, against 2026-09-10. Over those windows SPY returned **-3.71% (1m)** and **-4.13% (3m)**.
- Dividends and earnings come from `get_security_calendar`. All eight returned `earnings: null` (ETF) and an **empty `dividends` list**, so no ex-date was stated (dividend data refreshed 2026-12-10 00:55-04:09Z). The sector SPDR reports list last year's December ex-date as 2025-12-22 and this year's quarterly ex-dates as 03-23, 06-22 and 09-21. **This points to an ex-date around 2026-12-21, but that is an inference and not confirmed.**
- Intraday "now" figures (~14:45Z) come from the main session's quotes, **not from Tauric**.

Data notes:
- The 2026-12-09 daily bar is `status: unsettled` (settled_through 2026-12-08) in every history pull. `session_complete` is true, so the close is used as final.
- The first XLF/XLE history calls hit Tauric's 60 req/min rate limit, most likely because the stock-sweep subagent was running at the same time. Both retries succeeded, so no data is missing.
- **Level correction for XLI:** yesterday's 03-decisions.md treats 173.04 as XLI's 200-day. Per Tauric, 173.04 is the **2026-12-03 intraday swing high**. The 200-day is **172.32** (`get_security_technicals`, 12-09). The XLV 50-day is now **179.93**, not 179.67.

Raw extract: `raw/sweep-etfs.json` (stance, report dates, thesis catalysts, calendar, all technical numbers).

## Table

| Sym | Tauric 12-month opinion | Report data_session / prepared_for | Key drivers (report) | Key risks (report) | Upcoming catalysts (thesis, gen. date) | Ex-div (calendar) | 1-4 week swing read |
|---|---|---|---|---|---|---|---|
| SPY | neutral | 12-09 / 12-10 (read by main) | Fwd P/E 19, lowest since 2023; median +4.2% 3m after VIX spikes; second-biggest point gain on 11-23 | CAPE 40 / Buffett indicator ~250%; NVDA 7.6% weight; Sec.301 tariffs; core PCE 3.3% | FOMC 12-09 (done); CPI 12-10 (done); shutdown 12-12 (thesis 12-08) | none stated | Below the 50d and 200d with ADX 32.6. Range 714.5-741.3 and no long setup. |
| QQQ | neutral | 12-09 / 12-10 (read by main) | Fwd P/E 17.5, lowest since 2016; Nasdaq EPS est. +44%/+26%; record inflows | SI 11% of shares; chips = 12 of the 14-pt drawdown; NVDA material weakness; 10Y ~5% | Anthropic joins NDX 12-21; FOMC 12-09 (done); NVDA 10-Q (undated) (thesis 12-07) | none stated | Below the 50d (692.9) and 200d (685.0), but MACD is above signal. A bear-market bounce with no setup until a close >675.5. |
| IWM | neutral | 12-09 / 12-10 (read by main) | Rotation into small caps and value; R2000 EPS growth seen outpacing the S&P | Tudor $8.75B puts; rate hikes; China tariffs | Dec FOMC (done) (thesis 12-01, **9 days old**) | none stated | 50d below 200d and price below both. Down ~1% today, near 12-09 support at 268.4. No setup. |
| XLK | neutral | 12-09 / 12-10 | Fwd P/E ~20 reset; tech usually hits new highs 2-7 months after 6% drops; semis rebound | Top 3 holdings = 40%; NVDA governance, CreditWatch and export halt; hike path; tech has erased its YTD gains | Dec FOMC (done); NVDA call without Huang (undated) (thesis **12-10**) | none stated | Oversold bounce: RSI 44, MACD above signal, leading today (+0.6%). Still -9.2% below the 50d with 3m RS -8.9pp, so it is not a trend long. Watch for a close >168.36. |
| XLF | neutral | 12-09 / 12-10 | Insurers benefit from higher rates; financial conditions loose (NFCI -0.42) | Tepid loan demand; 83% of bank execs pessimistic; MACD negative | **none listed** (thesis 12-03) | none stated | Flat range: ADX 3.9, MACD below signal, between the 50d and 20d. No edge. |
| XLE | neutral | 12-09 / 12-10 | Energy EPS est. +127.6%; 2.42% yield; above the 200d | EIA ~$80 2027 crude; Iran de-escalation; put-heavy flow | Only undated Q3-earnings items (thesis 11-18, **22 days old**) | none stated | Best 1m RS (+5.1pp), above the 200d (59.75) but capped by the 50d (64.44). ADX 10.3 says range. Watch for a close >64.44. |
| XLV | neutral | 12-09 / 12-10 | +19% YTD defensive rotation; lower vol (22.7% vs 26.6%); above the 50d and 200d | Fwd P/E ~22; Break Up Big Medicine Act and CMS CRUSH (UNH); top 5 = 44.5% | Only past items (thesis 12-02) | none stated (likely ~12-21, unconfirmed) | Best trend (3m RS +15.5pp), but MACD is just under signal and it is **down ~1.0% intraday (~182.0), below yesterday's 183.5-184.5 hold zone**. Still above the 180.56 / 179.93 support. Wait. |
| XLI | neutral | 12-09 / 12-10 | ~$877M one-sided creations late Nov; RTX $340B backlog; GDP 4.3% | Below the 200d; ADXR 14.9 is weak; top-10 concentration; rates/tariffs | RTX (past, undated) (thesis 11-30) | none stated | MACD crossed above signal and price is above the 20d/50d, but below the 200d (172.32) with the 50d under the 200d. Down 1.3% today (~166.4), far from the 173.04 trigger. No setup. |

## Technical table

Close is 2026-12-09 (Tauric). SMA20, returns, RS, swing levels and ATR are computed from `get_security_history`. SMA50/200, RSI, MACD and ADX come from `get_security_technicals` (12-09). The arrows show the close vs each MA. "Now" is approximate, from the main session's quotes.

| Sym | Close 12-09 | Now ~14:45Z | SMA20 | SMA50 | SMA200 | vs 20/50/200 | RSI14 | MACD / signal | ADX | 1m ret | 3m ret | RS vs SPY 1m / 3m | ATR14 | Support (date) | Resistance (date) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| SPY | 724.75 | 723.78 (-0.13%) | 730.70 | 751.28 | 733.06 | below / below / below | 43.9 | -6.70 / -7.68 (above) | 32.6 | -3.71% | -4.13% | 0 / 0 | 12.47 | 714.55 (12-09 low), 686.75 (11-20) | 741.32 (12-02), 763.04 (11-12) |
| QQQ | 653.69 | ~656 (+0.4%) | 656.64 | 692.87 | 685.01 | below / below / below | 45.9 | -9.67 / -12.08 (above) | 19.4 | -3.78% | -7.66% | -0.1 / -3.5pp | 17.33 | 641.28 (12-07), 606.23 (11-20) | 675.47 (12-03), 695.57 (11-11) |
| IWM | 272.48 | ~269.8 (-1.0%) | 272.03 | 275.56 | 279.30 | above / below / below | 48.3 | -0.93 / -1.39 (above) | 21.4 | -3.55% | -5.04% | +0.2 / -0.9pp | 4.90 | 268.42 (12-09), 256.32 (11-20) | 278.25 (12-04), 283.72 (11-11) |
| XLK | 160.84 | ~161.8 (+0.6%) | 162.62 | 177.14 | 172.28 | below / below / below | 44.4 | -4.23 / -5.06 (above) | 21.0 | -5.88% | -13.06% | -2.2 / -8.9pp | 5.71 | 156.12 (12-07), 148.09 (11-20) | 168.36 (12-03), 176.49 (11-11) |
| XLF | 56.20 | n/q | 56.78 | 56.15 | 54.03 | below / above / above | 46.7 | -0.067 / +0.020 (**below**) | 3.9 | -3.09% | -0.83% | +0.6 / +3.3pp | 0.92 | 55.74 (12-09), 54.43 (11-20) | 57.56 (12-02), 59.08 (11-12) |
| XLE | 62.82 | n/q | 62.40 | 64.44 | 59.75 | above / below / above | 48.7 | -0.44 / -0.69 (above) | 10.3 | +1.42% | -2.67% | **+5.1** / +1.5pp | 1.27 | 62.16 (12-09), 59.55 (11-24) | 64.24 (12-02), 64.97 (11-13) |
| XLV | 183.81 | ~182.0 (-1.0%) | 183.84 | 179.93 | 161.72 | ~at / above / above | 52.1 | 0.87 / 1.00 (**below**) | 15.7 | -2.40% | +11.38% | +1.3 / **+15.5pp** | 3.24 | 182.59 (12-09), 180.56 (12-01) | 186.54 (12-07), 191.33 (11-16) |
| XLI | 168.58 | ~166.4 (-1.3%) | 166.38 | 167.36 | 172.32 | above / above / below | 52.7 | 0.42 / -0.07 (above) | 13.3 | -0.18% | -0.89% | +3.5 / +3.2pp | 3.27 | 164.95 (12-08), 155.70 (11-20) | 173.04 (12-03), 175.31 (09-04) |

n/q = no intraday % given to this subagent. The SMA50 vs SMA200 cross per Tauric: above for SPY, QQQ, XLK, XLF, XLE and XLV; **below** (death cross) for IWM and XLI.

## Read-through vs yesterday's plan (03-decisions 2026-12-09)
- **XLV (Overweight-conditional):** the condition was to hold 183.5-184.5 after CPI. At ~182.0 intraday it is **not holding** the zone. It is still above the invalidation level (close <179.9 ≈ the 50d of 179.93) and above the 12-01 swing low at 180.56. MACD is marginally below signal. Tauric's report is still neutral. The conditional entry is **not met today**. A close back above 183.5, or a pullback holding 180.5-181 on a later day, would bring it back.
- **XLI (watch for a close >173.04):** not triggered. At ~166.4 it is below the 50d (167.36) intraday. The actual 200d is 172.32 and 173.04 is the 12-03 high, so a close >173.04 still clears both.
- **Constructive 1-4 week long setups today: none.** The nearest candidates are XLV, which has the best trend but failed its hold zone intraday, and XLE, which has the best 1m RS but is capped by its 50d at 64.44 with ADX 10. Neither meets a buy trigger today.

## Tauric request count
39 calls in all: 5 research, 8 thesis, 8 technicals, 8 calendar and 10 history. The history count includes the 2 calls that hit the rate limit and were retried.
