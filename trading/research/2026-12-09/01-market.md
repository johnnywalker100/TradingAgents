# 01 - Market and macro, 2026-12-09 (Wednesday), read at ~09:45-09:50 ET

Sources: Tauric `get_market_digest` (dg_f932782ed112405f, generated 2026-12-09T07:36Z), `get_equity_sectors` and
`get_equity_sector_rotation` (snapshot 14:45Z), `get_cross_asset` (14:25-14:35Z), `get_yield_curve` (curve date 12-07),
`get_credit_spreads` (12-07), `get_volatility_term_structure` (spot 14:25Z, term points 12-08 close),
`get_central_bank_rates` (EFFR 12-07), `get_equity_movers` (14:45Z), Tauric `search_news` (articles cited by id),
Robinhood `get_equity_quotes` (14:45Z). Tauric's digest is Tauric AI's summary and is named as such.

## Session so far (14:45Z, ~15 min after the open)
| Gauge | Level | Change | Source |
|---|---|---|---|
| SPY | 726.38 | +0.28% vs 724.36 | Robinhood quote 14:45Z |
| QQQ | 652.26 | +0.39% | Robinhood quote 14:45Z |
| IWM | 272.31 | +0.67% | Robinhood quote 14:45Z |
| VIX | 21.89 | +0.06 (5d +14%) | Tauric cross_asset 14:25Z |
| 10Y yield | 4.975% | -2.9 bp | Tauric cross_asset 14:30Z |
| 5Y yield | 4.816% | -3.2 bp | Tauric cross_asset 14:30Z |
| DXY | 104.59 | -0.14% | Tauric cross_asset 14:35Z |
| WTI | 83.11 | +1.0% | Tauric cross_asset 14:35Z |
| Gold | 3,813 | +0.4% | Tauric cross_asset 14:35Z |

Sectors (Tauric `get_equity_sectors`, 14:45Z): XLB +1.35%, XLI +0.94%, XLF +0.69%, XLE +0.41%, XLK +0.37%,
XLY +0.21%, XLC +0.14%, XLU +0.12%, XLV +0.05%, XLRE -0.07%, XLP -0.22%. Tauric rotation signal: **risk-on**
(spread 1.57 pts; leaders XLB/XLI/XLF, laggards XLV/XLRE/XLP). Note: 15 minutes into a session, ahead of FOMC.

Movers (Tauric `get_equity_movers` 14:45Z): earnings/event gaps dominate the gainers (AVAV +24.8%, CHWY +24.3%,
MOD +23.5%), plus crypto-linked names (CRCL +9.8%, COIN +9.7%, MSTR +7.4%). NVDA is the most active name (+1.9%,
51M shares) amid the governance and export-control story. None of the gap names is a sensible 1-4 week entry on the
day of a 20%+ gap and an FOMC; for the sweep's 3 extra names I took the rotation leaders XLB and XLI and carried over
SHOP (yesterday's lead watch name).

## Rates, Fed, credit, volatility
- Fed: decision today 14:00 ET. CME FedWatch ~95% for +25 bp to 4.00-4.25% (art_2y8Q dailyforex 12-09; art_2xyo CNBC
  12-08). Focus is the dot plot: Deutsche Bank expects the median to show one more hike in 2027, futures price ~two
  (art_2y8Q). Chair Warsh's press conference under political pressure (Trump calling for cuts; art_2wM7, art_2x52).
- EFFR 3.89% (12-07, Tauric central_bank_rates). ECB deposit rate 2.50% (12-09). BoC expected to hike to 2.75% today;
  RBNZ hiked to 3.00% overnight (art_2y8Q). A global tightening cycle.
- Curve (12-07, Tauric yield_curve): 1M 4.28, 3M 4.37, 2Y 4.79, 5Y 4.84, 10Y 5.01, 30Y 5.37. 2s10s = +22 bp
  (computed), positively sloped; 10Y near 5% is a headwind for long-duration equities.
- Credit (12-07, Tauric credit_spreads OAS): BBB 1.21, BB 2.17, B 3.99, CCC 13.64. IG/HY broadly contained; CCC wide.
- Vol (Tauric vol term structure): VIX 21.89 spot; 12-08 closes VIX9D 23.37 > VIX 21.83, VIX3M 22.82, VIX6M 23.69.
  Overall contango (slope 0.99) but the 9-day point above spot = event premium for FOMC + CPI.
- Labor: November payrolls -6k, unemployment 4.0%, prior two months revised -78k (art_2wM7, art_2x52).
- Inflation: October core CPI +0.3% m/m; November CPI due Thu 12-10 08:30 ET; consensus headline -0.1% m/m / 3.7% y/y,
  core +0.2% m/m / 2.9% y/y (art_2xeL Kiplinger 12-08).
- S&P 500 closed 7,257.08 on 12-08, ~1.5% below its 200-day SMA near 7,367 (art_2y8Q). It closed in correction on 11-20
  and the Nasdaq erased its 2026 gains (art_2x52).

## Scheduled catalysts, next 2 weeks
- Wed 12-09 14:00 ET: FOMC decision, SEP/dots, Warsh press conference 14:30.
- Wed 12-09: NVDA delayed 10-Q filing deadline (Tauric digest); MSFT Patch Tuesday for actively exploited Exchange
  zero-day (Tauric digest).
- Thu 12-10 08:30 ET: November CPI.
- Fri 12-11: US government funding deadline (12-08 run journal).
- Mid-December: retail sales, PPI, and Dec 18-19 quad witching / index rebalance (typical calendar; dates not verified
  in Tauric this run).

## Read
The tape opened mildly bid with cyclicals (materials, industrials, financials) leading and yields a touch lower, and
Tauric's rotation gauge reads risk-on. But SPY and QQQ are still below their 50-day averages (12-08 run; refreshed in the
sweep), the S&P is below its 200-day, VIX is ~22 with a front-end event premium, and the next 30 hours hold a Fed hike
with a dot plot that could lean hawkish plus CPI. A new 1-4 week long opened this morning would be a bet on the
binary events, not on a setup.

**Verdict: neutral (cautious).** Not risk-off (credit contained, breadth positive this morning, rotation risk-on), but
no new swing longs before the FOMC decision and Thursday's CPI print; re-assess Thursday after CPI.
