# SHOP risk analysis, 2026-12-09 (Wed, FOMC day)

Research only (paper mode). No Robinhood tool was called; no order placed, changed or cancelled.
Question: is SHOP a good 1-4 week long swing entry today, and where is it invalidated? Answered from the risk side.
Updates `2026-12-08/SHOP-risk.md`; numbers re-run on a window one session newer.

**Sources**
- Daily bars: Tauric `get_security_history` (split_dividend_adjusted, `stale:false`), saved by Quant as `raw/bars-SHOP.json`
  (2025-12-09..2026-12-08) plus the 2025-12-08 bar from `raw/bars-SHOP-prior.json`; SPY from `raw/bars-SPY.json`.
  Window **2025-12-08..2026-12-08**, 252 bars / 251 returns. The 12-08 bar is `unsettled`, `session_complete:true`.
  I also pulled SHOP history myself before the Quant files appeared (same data).
- Intraday reference: 154.10 at 14:45Z (Robinhood quote via `02-sweep-stocks.md`); 12-08 close 150.85.
- Balance sheet / cash flow: Tauric `list_security_financials` (balance_sheet quarterly and cash_flow quarterly; 10-Q for
  quarter ended 2026-09-30, accession 0001594805-26-000068, accepted 2026-11-03). The cash_flow `ttm` request returned
  an empty `data` list, so TTM FCF is taken from the sweep (`02-sweep-stocks.md`: TTM FCF $2.66B, Tauric report).
- News: Tauric `list_news` (security:SHOP, since 12-08 14:00Z, pulled ~14:52Z 12-09): only art_2yem (fool.com 12-09,
  BFCM recap) and art_2xbg (fool.com 12-08, DASH vs SHOP). No new negative SHOP-specific item.
- FOMC/CPI event days: **dates are the standard 2026 Fed/BLS calendar as I know it, not verified in Tauric**
  (FOMC 01-28, 03-18, 04-29, 06-17, 07-29, 09-16, 10-28; CPI 01-13, 02-11, 03-11, 04-10, 05-12, 06-10, 07-14, 08-12,
  09-11, 10-14, 11-10). Treat the event-day stats as indicative.
- Computation: `python3 -I` scripts `risk.py`, `sim.py` in the session scratchpad `risk/` folder.

## 1. Price risk (window 2025-12-08..2026-12-08)

| Measure | Value | Note |
|---|---:|---|
| 1-day 95% VaR (historical) | **-6.00%** | Parametric -6.20%; ex-earnings days -5.70% |
| 1-day 95% ES | **-8.00%** | Ex-earnings -7.06%; 99% VaR -8.69% |
| Worst / best day | -15.62% (05-05, earnings) / +16.98% (08-05, earnings) | |
| Vol, annualized 20d / 60d / 1y | **59.4% / 57.3% / 60.3%** | Short-term vol at its 1y norm: not calm, not unusually hot |
| Beta vs SPY 1y / 60d | 1.67 (corr 0.42) / **1.80 (corr 0.64)** | Market sensitivity rising |
| Worst 5-day / 5th pct | -22.6% (from 01-29) / -12.8% | |
| Worst 20-day / 5th pct / median | -33.4% (from 01-08) / -24.2% / -0.9% | |
| Max drawdown | **-44.2%**, 170.83 (2025-12-26) -> 95.40 (2026-05-13) | Recovered 2026-10-09 |
| Current vs 1y closing high | -15.8% (high 179.22, 10-12) | |
| Largest down opening gaps | -12.7% (11-03 earnings), -9.0% (05-05 earnings), -4.9% (11-25), -4.8% (10-15), -4.1% (03-02) | Gap 5th pct -2.86%; 10 gaps <= -3% |
| Touch probability within 20 sessions | -3%: 82%, -5%: 76%, **-7%: 67%**, -10%: 55% | |

**Event days (indicative, see calendar caveat).**
- FOMC days: mean -0.95%, worst -4.54% (06-17, SPY -1.25%), stdev 2.19%; day after 07-29 FOMC was -5.24%.
  5 of 7 FOMC days were down or flat for SHOP.
- CPI days: mean -1.61%, worst -6.70% (02-11, but that coincides with Q4 earnings); excluding 02-11 the mean is
  about -1.10%. 7 of 11 CPI days negative. Day-after-CPI moves ranged -6.8% to +5.4%.
- Read: on FOMC/CPI days SHOP has behaved like ~2x SPY with a negative skew. Two such events fall in the next 24 hours.

**7%-stop simulation** (entry each close, 20 sessions, stop fills at min(open, stop), stop wins ties):

| Scenario | Stop first | Target first | Worst fill | EV/trade |
|---|---:|---:|---:|---:|
| -7% / +7.4% (~162 cloud top), all windows (n=232) | 57% | 41% | -13.37% | -1.10% |
| same, windows without earnings (n=152) | **49%** | **48%** | **-8.75%** | +0.04% |
| -7% / +15% (rule target), no earnings | 57% | 33% | -8.75% | +1.17% |

## 2. Balance sheet (10-Q, quarter ended 2026-09-30)
- Cash $1.868B + current marketable securities $2.859B = **$4.73B**; total current assets $7.79B vs current liabilities
  $1.60B (current ratio ~4.9x). **Debt lines (current and long-term) are blank** in Tauric's statement view: no debt reported.
- Q3 operating cash flow $818M, capex $2M -> Q3 FCF ~$816M; buybacks $562M. TTM FCF $2.66B (sweep, Tauric report).
- **Balance-sheet risk: negligible.** The risk channel is valuation (~87x P/E, ~65x FCF per Tauric thesis
  rv_0fa4453bd5610f3e) meeting a rate-hike week with 10Y near 5% (01-market).

## 3. Top 3 ways the trade loses

| # | Path | Likelihood (1-4 wk) | Size | Early warning |
|---|---|---|---|---|
| 1 | **Hawkish FOMC dots (today 14:00) or hot CPI (Thu 08:30) de-rate long-duration growth.** Beta 1.8 x a 1.5-2% SPY drop = -3% to -4% in a day; history shows -4.5% FOMC days and -5% day-after moves. | **Most likely** (inference: 5/7 FOMC and 7/11 CPI days negative for SHOP this year; 10Y ~4.98%) | -4% to -7% over 1-3 sessions; a 7% stop from 154 (143.3) is within one bad 2-day sequence | 10Y back above 5.05-5.1%; QQQ losing its 12-07 low; SHOP close < 146.2 (12-08 low) |
| 2 | **Rejection at 154-156.3 resistance / SMA50 153.9** (failed there 11-04 at 153.72 and 12-07 at 156.24), and the Muse/BFCM gap (12-07, from 141.67) fills back to ~141. | Likely, ~50% (the no-earnings sim shows 49% stop-first; inference that the gap fill is the mechanism) | Gap fill to 141 = -8.5% from 154.10, i.e. through a 7% stop | Intraday push above 154-156 that closes below 150; volume fading on up days |
| 3 | **Narrative/positioning unwind**: AI-agent orders only 0.02% of revenue (Triple Whale), BFCM share of Q4 GMV shrinking (Deutsche, per Tauric thesis), Form 144 sales after the rally (12-01, 12-04 per 12-08 file), 87x P/E. | Moderate; slow-moving, needs a trigger (inference) | -5% to -10% over 1-3 weeks | New Form 144/Form 4 sales; analyst downgrades on valuation; META/Muse headlines souring |

**Gap risk:** outside earnings the worst opening gap was -4.9% and the worst simulated stop fill -8.75%. Next earnings
2027-02-10 (sweep) is outside a 20-session hold from today, so the -13% to -17% earnings-gap tail does not apply.

**What the data cannot speak to:** insider sizes (Tauric insider feed empty in the 12-08 run), the 10-Q risk-factor
text (not re-read this run; carried from 12-07/12-08 files), Muse adoption numbers.

## 4. Dollar risk, 1 share (rule: max $250/position -> 1 share)
- At 154.10 (14:45Z): 7% stop = **143.31**, risk **$10.79/share**; with the worst non-earnings gap fill (-8.75%) **$13.48**.
- At 150.85 (12-08 close): stop 140.29, risk $10.56.
- At a 146-148 pullback limit: stop 135.8-137.6, risk $10.2-10.4.
- 1-day 95% VaR on 1 share at 154.10: -$9.25; ES -$12.33. Well inside the $75 daily-loss guard (rules).
- Thesis invalidation: daily close below **140.9** (SMA20, the base the 12-07 gap launched from); structure broken below 137.5.

## 5. Verdict
- **Entered today (FOMC day, before CPI): ELEVATED risk - not acceptable.** Two binary macro events in 24h on a beta-1.8,
  87x name pressing resistance; a 7% stop is touched in 67% of 20-session windows.
- **Entered after CPI (12-10 close or later), on either a close > 156.3 on volume or a pullback limit 146-148: ACCEPTABLE
  in size** ($10-11 at the stop on 1 share), though the edge is roughly a coin flip (EV ~0 to +1% per trade, no-earnings sample).
