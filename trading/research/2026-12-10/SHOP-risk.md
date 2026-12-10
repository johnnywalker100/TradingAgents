# SHOP risk analysis, 2026-12-10 (Thu, day after FOMC, CPI out)

Research only (paper mode). No Robinhood tool was called; no order placed, reviewed, changed or cancelled.
Question: is SHOP a good 1-4 week long swing entry today (plan: buy only on a close > 156.3, stop 143.3, target 165), and what makes it lose?
Updates `2026-12-09/SHOP-risk.md` with one more session (12-09) and today's macro outcome.

**Sources**
- Daily bars: 2026-12-09 `raw/bars-SHOP-prior.json` + `raw/bars-SHOP.json` (Tauric `get_security_history`, through 12-08) plus the 12-09 bar
  pulled today (Tauric `get_security_history`, O 150.195 H 157.27 L 150.195 C 154.08, `unsettled`, `stale:false`). SPY likewise
  (12-09 C 724.75). Window **2025-12-10..2026-12-09**, 251 bars. Saved as `raw/risk-bars-SHOP.csv`, `raw/risk-bars-SPY.csv`.
- Live reference: 154.15 (Robinhood, 14:50Z, per brief). Macro: `01-market.md` (CPI in line; 10Y 4.97%; VIX 22.05; shutdown deadline Fri 12-11 23:59 ET).
- News: Tauric `list_news` security:SHOP since 12-09 14:00Z (only art_2yQZ baystreet 12-09, TSX price move); `search_news` SHOP
  insider/class action/downgrade since 11-20 (art_2n8D, art_2mKp, art_2mVx: BFCM share-of-Q4 debate, Deutsche Bank; art_2lD5).
- Balance sheet: unchanged from 12-09 file (10-Q Q3, no debt, cash+securities $4.73B, TTM FCF ~$2.66B). Not re-fetched.
- Earnings days excluded in "ex-earnings" stats (from 12-09 file): 02-11, 05-05, 08-05, 11-03. Next earnings 2027-02-10 (Tauric calendar, via sweep) — outside a 20-session hold.
- Computation: `python3 -I` scripts in `/tmp/claude-0/risk1210/` (not in repo).

## 1. Price risk (window 2025-12-10..2026-12-09)

| Measure | Value | Note |
|---|---:|---|
| Vol, annualized 20d / 60d / 1y | 56.8% / 56.5% / 60.1% | ex-earnings 1y 54.8%. Normal for SHOP, not calm |
| 1-day 95% VaR / ES (historical) | **-6.00% / -8.00%** | ex-earnings -5.70% / -6.96%; 99% VaR -8.69% |
| Beta vs SPY 1y / 60d | 1.66 (se 0.23, corr 0.42) / **1.79 (se 0.28, corr 0.64)** | rising market sensitivity |
| Largest down days | -15.6% (05-05 earn), -9.8% (02-03), -8.7% (11-03 earn), -8.6% (01-30), -7.6% (09-08) | 3 of the 5 are non-earnings |
| Largest down opening gaps | -12.7% (11-03 earn), -9.0% (05-05 earn), **-4.9% (11-25)**, -4.8% (10-15), -4.1% (03-02) | ex-earnings worst -4.9%; 8 gaps <= -3%, none <= -5% |
| Max drawdown | -44.2%, 170.83 (2025-12-26) -> 95.40 (2026-05-13) | recovered 2026-10-09 |
| vs 1y closing high | -14.0% (179.22, 10-12) | |
| 1y return / Sortino / Calmar | -8.6% / -0.31 / -0.19 | rf 4.37% (3M bill, `01-market`) |
| 20-session return 5th pct / median / worst | -24.2% / -1.1% / -33.4% | |
| Touch prob. within 20 sessions | -3% 83%, -5% 77%, **-7% 68%**, -10% 55% | |
| ATR14 (simple) | 8.71 = 5.7% of price | a 7% stop is only **1.24 ATR** |

**7%-stop simulation** (entry at each close, 20 sessions, stop fills at min(open, stop), stop wins ties):

| Scenario | Stop first | Target first | Gap-through-stop | Worst fill | EV/trade |
|---|---:|---:|---:|---:|---:|
| -7% / +7%, all windows (n=241) | 58% | 40% | 5.8% | -13.4% | -1.36% |
| -7% / +7%, no earnings in window (n=161) | **51%** | **47%** | **3.7%** | -8.8% | -0.36% |
| -7% / +15%, no earnings (n=161) | 58% | 33% | 4.3% | -8.8% | +0.97% |

Post-up-gap behaviour (opening gap >= +5%, n=5, small sample): 20-session lows of -0.6% to -13.2% below the gap-day close;
two of five fell >10% within 20 sessions (02-11, 04-08).

## 2. Plan check against rules (important)

- Rules: hard stop **7% below entry**. A buy on a close > 156.3 at ~156.3 implies a rule stop of **145.36**, not 143.3.
  143.3 is **-8.3%** below 156.3 (and exactly -7.0% below 154.15, today's price). **Stop 143.3 breaches the 7% rule for any
  entry above ~154.1.** Use stop = 0.93 x actual fill (e.g. 145.4 at 156.3; 146.3 at 157.3).
- Target 165 from 156.3 = +5.6% against -7% risk: **R:R about 0.8:1** before slippage. The sim shows a +7% target is hit first only
  47% of the time even outside earnings, so a +5.6% target with a -7% stop is roughly break-even at best (inference).
- Position: 1 share (~$156) inside the $250 cap. Dollar risk at the rule stop ~$10.9; worst non-earnings gap fill (-8.8%) ~$13.8.

## 3. Top 3 ways the trade loses

| # | Path | Likelihood (1-4 wk) | Early warning |
|---|---|---|---|
| 1 | **Breakout fails at 156.2-157.3** (12-07 and 12-09 highs; 12-09 closed 154.08 after printing 157.27) and the 12-07 BFCM/Muse gap (from ~141.7) fills. Stochastic %K 82 / CCI 161 (sweep) = short-term extended. | **High, ~50%** (sim: stop-first 51% in no-earnings windows; inference that the gap fill is the mechanism) | close back below 154 within 2 sessions of a breakout; a close below 147.0 (12-07 low); up-day volume fading |
| 2 | **Macro/rate shock on a beta-1.8 name**: 10Y back above 5.05-5.1%, January hike pricing (75% per art_2z4z), DXY at 52-wk high, weekend **shutdown** (deadline Fri 12-11 23:59 ET) -> Monday gap. Beta 1.8 x a 2% SPY drop = ~-3.6%. | Moderate, 30-40% (inference) | 10Y > 5.05%; QQQ losing its 12-07 low; SPY closing below 714.5 (12-09 low); no CR passed by Fri afternoon |
| 3 | **Narrative/valuation unwind**: ~87x P/E, ~65-69x FCF (Tauric thesis; art_2lD5); BF share of Q4 GMV shrinking (Deutsche, art_2mKp); AI-agent orders only 0.02% of revenue; insider Form 144s after rallies (12-01, 12-04 per 12-08 file). | Low-moderate, slow (inference) | analyst valuation downgrades; new Form 4 sales; poor holiday-season read-throughs from peers |

**Gap-through-stop probability:** ~4% per 20-session window outside earnings (7% of stop-outs), worst fill -8.8%. With no
earnings until 2027-02-10, the -13% to -17% earnings-gap tail does not apply. The weekend shutdown is the one identifiable gap catalyst
(inference: SHOP's worst non-earnings gap -4.9% would still open above a 7% stop on its own).

**What the data cannot speak to:** Form 4/144 sizes (Tauric insider feed empty in earlier runs; not re-fetched), the class-action
timetable, BFCM-to-Q4 conversion, and whether today's intraday tape is distribution or accumulation (no intraday bars pulled).

## 4. Verdict

**MARGINAL - acceptable only as specified and with the stop corrected.** CPI/FOMC are out of the way (yesterday's main objection is gone),
balance-sheet risk is negligible and no earnings fall in the hold. But SHOP fails to hold the 7% stop in about half of no-earnings
windows, the trigger sits right at a twice-rejected ceiling, and the stated 143.3 stop / 165 target give **R:R < 1 and break the
7% rule**. Acceptable if: daily close > 156.3 (preferably > 157.3, the 12-09 high), 10Y < 5%, stop = 0.93 x fill, 1 share, and
preferably not added on Friday into the shutdown deadline.
