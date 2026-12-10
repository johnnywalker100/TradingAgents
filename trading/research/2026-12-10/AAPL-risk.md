# AAPL risk analysis, 2026-12-10 (Thu)

Research only (paper mode). No Robinhood tool was called; no order placed, reviewed, changed or cancelled.
Question: is AAPL a good 1-4 week long swing entry today (last 350.94), and what makes it lose?

**Sources**
- Daily bars: Tauric `get_security_history` AAPL 2025-12-10..2026-12-09 (251 bars, adjusted, `stale:false`, 12-09 `unsettled`),
  saved as `raw/risk-bars-AAPL.csv`; SPY as in `SHOP-risk.md`. Live 350.94 (Robinhood 14:50Z, per brief), -0.38% vs 12-09 close 352.27.
- News (Tauric): `list_news` security:AAPL since 12-08 (art_2zGU 247wallst 12-10, art_2zFY fool 12-10, art_2zIM t3 12-10, art_2zgr pcmag
  12-09, art_2z4z investinglive 12-09); `search_news` OpenAI litigation (art_2lin Decrypt 11-27, art_2lb3 CNBC 11-27, art_2nBE 12-01, art_2npL 12-01).
- Tauric thesis/report (via `raw/stocks-research-thesis-calendar.json`): stance neutral, OpenAI counterclaim answer due **12-18**, SCOTUS Epic
  oral args 2027-01-11, next earnings **2027-01-28**, mean target 348.62 (below price).
- Earnings reaction days inferred from bars: 01-30, 05-01, 07-31, 10-30 (2026).
- Balance sheet not fetched (budget); per Tauric thesis FY26 FCF $136B, buybacks $86.4B (art_2zGU). Not a 1-4 week risk.

## 1. Price risk (window 2025-12-10..2026-12-09)

| Measure | Value | Note |
|---|---:|---|
| Vol, annualized 20d / 60d / 1y | **17.0%** / 20.4% / 25.0% | calm, below its year |
| 1-day 95% VaR / ES | **-2.01% / -3.47%** | 99% VaR -4.33% |
| Beta vs SPY 1y / 60d | **0.56** (se 0.10, corr 0.34) / 0.47 (se 0.12) | defensive |
| Largest down days | -7.4% (07-31 earn), -6.1% (06-25), -5.0% (02-12), -3.6% (06-09) | |
| Largest down gaps | -8.6% (07-31 earn), -3.8% (11-03), -2.6% (10-09) | ex-earnings worst -3.8%; 1 gap <= -3% |
| Max drawdown | -12.7%, 314.69 (06-02) -> 274.70 (06-25) | recovered 07-09 |
| vs 1y closing high | -1.7% (358.54, 11-27) | pressing the top of a 346-359 range |
| 1y return / Sortino / Calmar | +27.0% / 1.32 / 2.13 | |
| 20-session ret 5th pct / median / worst | -7.7% / +2.4% / -11.5% | |
| Touch prob. within 20 sessions | -3% 62%, -5% 43%, **-7% 23%**, -10% 10% | |
| ATR14 | 7.54 = 2.1% | 7% stop = **3.3 ATR**: wide relative to its noise |

**7%-stop simulation:** no-earnings windows (n=161): stop first 24%, +7% target first 30% (rest time out), gap-through-stop
6.2% (driven by multi-day slides ending in a gap; worst fill -7.8%), EV +0.66%/trade. With +15% target the target is almost never
reached (3%), EV +0.89%: AAPL's edge in this window was drift, not range expansion.

## 2. Top 3 ways the trade loses

| # | Path | Likelihood (1-4 wk) | Early warning |
|---|---|---|---|
| 1 | **Range failure / dead money**: price is 1.7% under the 358.54 high with a mean Street target (348.6) below price and ~40x trailing P/E; ADX 7.4 (no trend). Most likely outcome is a chop between 345.9 (12-04 low) and 358.5, i.e. the 20-day hold times out near flat. | **High, ~50%** of a sub-2% result (inference from ADX/range; sim: 46% of windows hit neither +7% nor -7%) | rejection again at 356-359; close below 345.9 opens 340.6 (11-20 low) |
| 2 | **Rotation out of the "safe-haven" trade**: AAPL is one of only two Mag-7 names up in 2026 (art_2zFY); a risk-on chase into beaten-down AI semis (AVGO/NVDA today) or **Nasdaq-100 rebalance funding Anthropic's inclusion 12-21** (AAPL is a top weight: inference) could drain it. Memory-cost margin squeeze (GM guide 45-46%), Apple wearables -10% (art_2zIM). | Moderate, 25-35% (inference) | AAPL lagging QQQ on up days; volume spike on 12-18 (quad witching) / 12-21 |
| 3 | **Legal headlines**: OpenAI counterclaims (trade secrets, supplier coercion; art_2lin), Apple's answer due 12-18; Epic SCOTUS 01-11; P-256 root-program change is operational, not financial. | Low for a >7% move (procedural filings; inference) | an injunction or a regulator joining; Epic ruling leaks |

**Gap-through-stop probability:** low. Outside earnings the worst opening gap was -3.8%; a -7% stop (326.4) is ~3.3 ATR away and was
touched in 23% of 20-session windows; gap-through about 6% of windows, with fills only to ~-7.8%. Earnings (01-28) are outside a hold
that starts today (20 sessions end ~01-08/01-09), so the -8.6% earnings-gap tail does not apply if the 20-day max hold is respected.

**What the data cannot speak to:** exact Nasdaq-100 rebalance flows; Apple's answer content on 12-18; memory-price path into the January print.

## 3. Sizing (cap $250 -> ~0.71 share at 350.94)
- 7% stop 326.37 -> risk ~$17.5; 1-day ES (-3.47%) ~$8.7. A whole share ($351) breaks the cap; needs a **fractional limit order** (confirm
  in the review step that Robinhood accepts it).

## 4. Verdict
**ACCEPTABLE risk, low reward.** AAPL has the lowest vol, beta and tail of the three and no earnings in the window; the main risk is
not losing 7% but tying up the slot for a flat 20 days. A better entry (risk-wise) is a close above 358.54 (breakout, stop 0.93 x fill) or
a pullback toward 346 that holds. Do not buy if the main session cannot place a fractional limit order within the $250 cap.
