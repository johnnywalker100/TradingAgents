# 02 - Stock sweep: NVDA, MSFT, AAPL, SHOP (2026-12-09, paper mode)

Research only; no orders. Sources: Tauric `get_security_research`, `get_security_thesis`, `get_security_technicals`, `get_security_history` (1d from 2026-06-01, incl. SPY), `get_security_calendar`, all pulled 2026-12-09 (NY). Technicals and daily bars run through the **2026-12-08 close** (the 12-08 bar is `session_complete: true`, `status: unsettled`). Return windows: 1m = 21 sessions, 3m = 63 sessions. SMA20 = Bollinger middle band (Tauric technicals). Intraday prices at 14:45Z come from the caller's digest, not Tauric.
SPY benchmark (Tauric get_security_history, 2026-12-08): close 724.36, 1m -1.49%, 3m -4.75%.

Raw files: `raw/sweep-stocks.json`, `raw/<SYM>-tauric-report.md`, `raw/<SYM>-tauric-thesis.md`.

## Tauric opinion and news

| Symbol | Tauric 12-month opinion (stance) | Report data_session / prepared_for | Stale? | Key drivers (Tauric thesis/report) | Key risks (Tauric thesis/report) | Catalysts (Tauric thesis) | Next earnings (Tauric calendar) |
|---|---|---|---|---|---|---|---|
| NVDA | **n/a**: get_security_research returned `response_too_large` (69,267 B > 65,536 B), the same as on 12-08 | n/a (thesis rv_5e8de8a8 generated 2026-12-09 08:33Z) | n/a | FQ3 FY27 revenue $115.8B (+103% YoY); FQ4 guide $127.4-132.6B; FY28 growth outlook ~75%; supply-chain expansion | Down >45% from its October high; DOJ superseding indictment (12-08) over $2.5B of B200/H200 diverted via Megaspeed; 10-Q delayed for material weaknesses, SEC scrutiny; S&P CreditWatch negative; zero China data-center revenue forecast; Delaware fiduciary suit | 10-Q due 12-09; Huang at House Intel 12-10; Lutnick at Senate Banking 12-17 | 2027-02-24 |
| MSFT | **neutral** (-10% to +10%); cut from positive on 12-08 | 2026-12-08 / 2026-12-09 | No | Azure +48% to $33.16B; commercial RPO +73% to $677B; Q revenue +18.8%, NI +32%; low net debt $15.2B | ~$170B CY capex, FCF yield 1.69% vs 10y at 5.01%; Nov 12-13 outage; EU DMA gatekeeper for Azure (6-month compliance window); Exchange zero-day (CVSS 9.3, actively exploited); OpenAI revenue miss; 60k voluntary severance | FOMC 12-09 (hike expected); Nov CPI; Patch Tuesday fix for Exchange; DMA compliance | 2027-01-27 |
| AAPL | **neutral** (-10% to +10%) | 2026-12-08 / 2026-12-09 | No | FY26 revenue +15.1%, EPS +20.4%; FCF $136B covers buybacks plus dividends 1.33x; Services >40% of gross profit; iPhone Duo sell-out | ~36x forward P/E; mean target -1.5% vs close; gross-margin guide 45-46% (memory costs); 2027 shipment goal cut 5.6%; Epic/SCOTUS, OpenAI litigation; insider sales $169M, no buys | FOMC 12-09; OpenAI counterclaim answer due 12-18; SCOTUS oral argument 2027-01-11 | 2027-01-28 |
| SHOP | **positive** (>+10%) | 2026-12-07 / 2026-12-08 | **Yes**: no report for the 12-08 session. The payload has no `freshness.stale` field, so stale = data_session older than the latest completed session (12-08) | Q3 revenue +31.6%, op income +65.6%; Q4 guide low-30s %; BFCM $18.1B (+24%); TTM FCF $2.66B; mean target $176.78 | ~87x P/E, ~65x FCF; Q3 slight miss on GMV and subscriptions; BFCM growth decelerating; AI agent orders 0.02% of revenue; data class action | FOMC 12-09; Q4 report; MS "2027 vertical-software inflection" | 2027-02-10 |

## Technicals and relative strength (Tauric get_security_technicals and get_security_history, through the 2026-12-08 close)

| Symbol | Close 12-08 | SMA20 / SMA50 / SMA200 | RSI14 | MACD vs signal | ADX | ATR | 1m / 3m ret | RS vs SPY 1m / 3m (pp) | 20d high / low | 14:45Z price (digest) |
|---|---|---|---|---|---|---|---|---|---|---|
| NVDA | 129.86 | 151.66 / 190.57 / 200.62 (below all) | 31.5 | -14.72 vs -14.59 (below, hist -0.13) | 42.3 | 11.05 | -30.3% / -41.8% | -28.8 / -37.0 | 177.26 / 124.30 | 132.23 (+1.8%) |
| MSFT | 476.88 | 493.63 / 514.19 / 446.35 (below 20 and 50, above 200) | 42.4 | -14.74 vs -11.81 (below, hist -2.93, improving) | 33.0 | 15.54 | -9.9% / -2.8% | -8.5 / +1.9 | 543.14 / 446.13 | 465.09 (-2.5%) |
| AAPL | 354.05 | 351.67 / 345.01 / 307.48 (above all) | 55.5 | 1.57 vs 2.21 (below, hist -0.65) | 8.7 (no trend) | 7.40 | +3.5% / +12.4% | +5.0 / +17.1 | 360.83 / 340.56 | 351.90 (-0.6%) |
| SHOP | 150.85 | 140.86 / 153.91 / 131.76 (above 20 and 200, below 50) | 55.6 | -2.00 vs -4.06 (above, hist +2.05) | 22.2 | 8.29 | +1.3% / +19.0% | +2.8 / +23.7 | 156.24 / 122.83 | 154.10 (+2.2%) |

## 1-4 week read (from technicals)

- **NVDA**: firmly in a downtrend. Price sits below the 20, 50 and 200-day averages, ADX 42 shows a strong trend, MACD is below its signal and RS is the worst of the group (-29pp over 1m). RSI 31.5 near the lower band (125.97) and the 20d low (124.30) puts it in oversold territory, but the 10-Q, the 12-10 testimony and the DOJ case are binary headline risks. Resistance sits at the SMA20 (~151.7). **No long setup.**
- **MSFT**: in a pullback below the 20 and 50-day averages. The 12-08 bounce (+4%) is being faded today (465 intraday, -2.5%), heading back toward support at the 446-450 20d low and lower band; the 200-day is 446. MACD is negative but improving. Resistance is at the SMA20 (493.6), then the SMA50 (514). The new Exchange zero-day and DMA headlines and Tauric's cut to neutral argue against it. **No long setup now**; a possible watch only if it holds 446-450 and reclaims the SMA20.
- **AAPL**: an uptrend (above all MAs, RS +5pp/1m), but ADX 8.7 means it is range-bound between ~343-345 support (SMA50 and lower band) and 358.5-360.8 resistance (52-week closing high and 20d high). MACD is slightly below its signal, PVO is negative, and the stock is 1.3% from its high, so upside to resistance is ~2% against ~2.5% downside to support. **Neutral/range; not an attractive entry.**
- **SHOP**: improving. Above the SMA20 and SMA200, MACD crossed above its signal (hist +2.05), RSI 55.6, RS +2.8pp/1m and +23.7pp/3m. The 12-08 close of 150.85 sits just below the SMA50 at 153.91. Intraday at 154.10 it is testing the SMA50 and the upper band (154.86). Resistance is the 12-07 high at 156.24 (yesterday's trigger was 156.3), then the Ichimoku cloud top at 162.5. Support is 146.2-147 (12-07/12-08 lows), then the SMA20 at ~140.9 (yesterday's stop level). **Constructive, but the trigger has not fired**: it needs a daily close above ~156.3 on volume after CPI (12-10). An intraday push on FOMC day does not qualify. Tauric's report is stale (data_session 12-07).

## Conclusion: constructive 1-4 week long setups

No name has earnings in the next 5 trading days (the earliest is MSFT on 2027-01-27, Tauric calendar), so the earnings filter excludes nothing.

- **SHOP** is the only constructive long setup (Tauric positive, though the report is stale; MACD bullish cross; RS strong; reclaiming the SMA50). It remains **conditional**: wait for a daily close above ~156.3 (the 20d high, 156.24) on above-average volume after the 12-10 CPI, with a stop on a close below ~140.9 (SMA20). Risk/reward from 154 is about 1:1 to the 162.5 cloud top, so chasing intraday on FOMC day is not justified.
- **AAPL**: a range-bound uptrend with no edge at the top of its range. Pass.
- **MSFT and NVDA**: downtrends with active negative headlines. No long setup.
