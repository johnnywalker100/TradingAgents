# ANET (Arista Networks): Risk Analysis, 2026-12-15

Question: is a long swing entry at ~190.5 sound for 1-4 weeks? Where is it invalidated? How much should a disciplined trader with ~$1,000 cash and no positions risk on it? Plan under review: entry 188-192, stop 182 (close basis), T1 204-205, T2 212-217. Also: shares vs a ~30-45 DTE near-the-money long call.

Research only. No orders were placed and no Robinhood tools were called. Tauric calls made by this agent: 0. Balance-sheet and risk-factor data were already in the saved report and thesis, so no filings call was needed.

## Sources

- **Bars:** `raw/ANET-list_security_history.json` and `raw/SPY-list_security_history.json`. Both are Tauric `list_security_history`, 1d, adjusted, 127 sessions from 2026-06-15 to 2026-12-14, `stale: false`.
- **Tauric AI report:** `raw/ANET-get_security_research.json` (data_session 2026-12-14, stance positive), section "Macro, Risk & Liquidity".
- **Tauric AI thesis:** `raw/ANET-get_security_thesis.json` (rv_09b68751), `content.risks`.
- **Other agents' notes in this folder:** `01-market.md`, `ANET-equity.md` and `ANET-quant.md`.
- **"Computed":** my own python3 arithmetic on the saved bars. It describes **only** the 6-month window 2026-06-15 to 2026-12-14, which includes a -26.6% drawdown (Oct-Nov) and a strong Jul-Sep uptrend.

## Price risk (computed, daily close-to-close simple returns, n=126)

| Measure | ANET | SPY |
|---|---|---|
| 1-day 95% VaR (historical) | **-5.88%** (~ -$11.2 per share at 190.5) | -1.53% (computed, same window) |
| 1-day 95% expected shortfall (mean of the worst 5%) | **-8.26%** (~ -$15.7 per share) | -2.60% |
| 1-day 95% VaR (parametric, mean - 1.645 sd) | -6.29% | — |
| 1-day 99% VaR (historical) | -10.2% | — |
| Daily sd / annualized | 3.92% / 62.3% | — |
| Beta / correlation vs SPY (126 aligned returns) | **2.54 / 0.69** (matches `ANET-quant.md`) | 1 |

**Worst 1-day closes:**

| Date | Move |
|---|---|
| 2026-11-20 | -11.59% |
| 2026-11-05 | -10.82% |
| 2026-10-30 | -8.34% |
| 2026-10-22 | -7.19% |
| 2026-06-23 | -7.08% |

- The thesis gives -11.57% for 11-20, which agrees with my figure.
- `ANET-quant.md` lists -12.32% and -11.46% for the same days, probably on a log or different basis. This difference is not resolved; the conclusion is the same either way.

**Worst 5-day closes (ending on the date shown):**

| Date | Move |
|---|---|
| 2026-10-16 | -18.3% |
| 2026-11-25 | -15.4% |
| 2026-11-20 | -15.0% |
| 2026-11-05 | -13.6% |

- The 5th-percentile 5-day return is -11.4%.
- The best 5-day moves were +29.8% (11-12) and +24.9% (08-05). This is a two-sided, high-volatility name.

## Overnight gaps (computed, open vs prior close, n=126)

- **Size of gaps:**
  - Mean absolute gap 2.03%, median 1.57%.
  - 90th percentile absolute gap 4.0%, 95th percentile 5.3%.
  - 30 of 126 sessions (24%) gapped 3% or more either way, and 9 sessions gapped 5% or more.
- **Downside gaps:**
  - 5th percentile -4.13%, 1st percentile -5.64%.
  - The worst gap was -6.24% (11-05); the next worst were -5.78% (10-30), -5.23% (06-23) and -5.15% (11-25).
  - No gap was as bad as -8%.
- **Gap past a 182 stop:**
  - From a 190 close, a gap below 182 needs -4.21% or worse. That happened in **7 of 126 sessions (5.6%)**.
  - From 190.5 it needs -4.47% or worse: **5 of 126 (4.0%)**.
  - The gaps cluster in the Oct-Nov selloff.
  - Inference: over a 5-10 session hold that starts near entry, the naive chance of one such gap is about 18-25% (5 sessions) to 33-44% (10 sessions). This overstates the risk once price moves away from the stop, and understates it if the AI tape breaks again.
- **Worst-gap scenario:** a gap like the worst in the window (-6.2%) from 190.5 opens near **178.7**, about $11.8 per share below entry versus the planned $8.5.
- **Intraday lows:** they reached 4.21% or more below the prior close in **28 of 126 sessions (22%)**. An intraday stop at 182 would be hit far more often than a close-basis stop, so keep the stop on a close basis (inference).

## What a "182 close stop" actually costs (computed)

**Simulation:**
- Enter at every close in the window.
- Exit at the first close within 20 sessions that is 4.46% or more below entry, which is 182 relative to 190.5.
- This produced 82 triggers.

**Realized loss at the triggering close:**

| Statistic | Loss |
|---|---|
| Mean | -6.8% |
| Median | -6.2% |
| 10th percentile | -9.7% |
| Worst | -13.6% |

- 51% of triggers lost more than 6%, and 27% lost more than 8%.
- Exiting at the next open after the trigger close gave a mean of -5.6% and a worst of -10.9%.

**Planning figure (inference):** the stop is $8.5 per share on paper. Budget **~$12 per share realistic** (-6.2%) and **~$18-26 per share tail** (-9.7% to -13.6%).

This adds to `ANET-quant.md`, which found that a -4.5% close stop was hit before +7% in 62% of 20-session paths. The stop is 0.73 ATR away (ATR 11.63), and the trade is roughly breakeven in expectancy at 190.5. A fill at 186-188 materially improves both.

## Balance sheet (from the Tauric report / `ANET-equity.md`; not re-fetched)

| Item | Value | Date / source |
|---|---|---|
| Cash and securities | ~$14.4B | Q3 2026, aol 2026-12-11 via the report |
| Debt | None | Q3 2026, aol 2026-12-11 via the report |
| Current ratio | 3.29 | 2026-09-30, Tauric computed |
| TTM operating cash flow | $5.2B | to 2026-09-30 |
| Buyback program | $2B | — |

**Balance-sheet risk: low.** This is not a solvency or dilution story. The Tauric report rates liquidity risk "Low", with a $239B market value and 5.0-10.2M shares a day.

## Risk list

| # | Risk | Likelihood within 1-4 weeks | Impact on this trade | Early warning |
|---|---|---|---|---|
| 1 | **AI-tape / beta drawdown.** Beta 2.54 (computed). SPY is in a strong downtrend (ADX 41, below the 50d and 200d; Tauric SPY report 12-15). Nasdaq 100 had its worst week since 3/2020 in late Nov (thesis). | **High** (inference: the regime is risk-off per `01-market.md`) | Stop hit, possibly through a gap | QQQ/XLK lose today's ORCL-led bounce; SPY closes below the 12-14 close of 697.43 and makes new lows; ANET closes below 186 (SMA20 186.5 / SMA50 187.6) |
| 2 | **Overhead supply at 199-212.** CEO and trust 10b5-1 sales at $199-204 (12-03) and $212 (10-06); a double top at 204-205 (12-03 and 12-14); 90-day insider sales of $832M (`ANET-equity.md`, Form 4 through 12-14). | **High** that T1 stalls; moderate that it reverses again | Caps the upside; lowers R:R | Another rejection at 200-202 on rising volume; new Form 4 prints near 200 |
| 3 | **Rates / central-bank week.** Fed hiked 12-09 to 4.00-4.25%; ~85% odds of a January hike are priced; ECB/BoE 12-17, BoJ 12-18; 10Y 4.88% (12-11); data-center bond spreads +118bp over 3 months (report). | Moderate | Pressure on long-duration AI names | 10Y above ~5.0% (the thesis cites >5.1% as a headwind); DXY extends past 106 |
| 4 | **Event cluster.** 12-15 to 12-18: Anthropic lockup, MU earnings and Lutnick NVDA chip-export testimony (12-17), quad witching 12-18. ~12-23: PCE. Late Dec: thin holiday liquidity. **2027-01-10: the US-China truce expires**, inside a 4-week hold. Also the Hawley "No AI Chips to China Act" (`01-market.md`). | Moderate | Gap risk (see the gap stats) | MU guide or capex tone on 12-17; export-control headlines; truce news in early January |
| 5 | **Customer concentration.** Two customers were 26% and 16% of 2025 revenue (thesis; fool 12-11). The report calls this the "single most important risk". | Low in the window (no dated catalyst; the next earnings date is **2027-02-09**, outside the hold) | Large if it hits (a hyperscaler capex cut) | Capex commentary from MSFT/META/ORCL; supply-chain checks; any 8-K |
| 6 | **Competition / Broadcom silicon dependence.** NVIDIA Spectrum-X and Celestica share the top of AI back-end Ethernet (report; Dell'Oro via digitaljournal 12-11). | Low in the window | Hurts the multiple, not a 4-week trade | Share data and analyst notes |
| 7 | **NVDA overhang.** China chip-diversion scandal and a material weakness in its 10-Q (digest via `01-market.md`). | Moderate | Contagion through the AI basket | NVDA headlines; SEC probe news |
| 8 | **Data gap.** The window covers 6 months only, and no implied volatility for ANET was seen by this agent. | — | VaR and gap figures may understate the tails | — |

## Invalidation

- **Hard:** a daily close below **182**.
- **Thesis-level:** a close below **181**, the cloud bottom and the Aug/Sep pivot lows (`ANET-quant.md`). The next supports are 175 and 172 (SMA200).
- **Early warning:** a close below **186** (both MAs lost), or SPY making new lows while ANET fails to hold 188.
- **Non-price exits:** a cut to the hyperscaler/ORCL capex narrative, a downgrade, or an export-control escalation hitting the AI basket.
- **Do not widen the stop to 175.** It cuts R:R to T1 to about 0.9 (`ANET-quant.md`) and doubles the dollar risk.

## Sizing (inference from the computed figures; ~$1,000 account, risk-off regime)

**Budget:** a disciplined swing trader risks 1-2% of equity per idea. In this regime (`01-market.md`: "default is cash") use the low end. **Max dollar risk: $20, about 2% of the account, measured on the realistic loss and not the paper stop.**

| Shares | Cost at 190.5 | % of account | Paper stop loss ($8.5/share) | Realistic loss (-6.2%) | Tail loss (-9.7% / worst -13.6%) |
|---|---|---|---|---|---|
| **1** | $190.50 | 19% | $8.50 | ~$12 | ~$18 / ~$26 |
| 2 | $381 | 38% | $17 | ~$24 | ~$37 / ~$52 |
| 3 | $571.50 | 57% | $25.50 | ~$35 | ~$55 / ~$78 |

**Recommendation:**
- **1 share at 188-191.** If there is a pullback fill at **186-188**, a second share is acceptable. That gives an average of ~188-189, paper risk of about $12-14 and a realistic loss of about $22.
- **Never more than 2 shares.**
- The 3-share line fails the budget at the realistic loss level.
- 1 share is $190.50, and even 1 share takes 19% of cash. The 1-2% risk budget, not the stop distance, is the binding limit.
- **Exits:** trim or exit at 200-204 (the supply zone). Hold a runner toward 212 only after a daily close above 205.

**Should a disciplined trader take it at 190.5? (inference)**
- **Acceptable only small.** The expectancy at 190.5 is about breakeven (`ANET-quant.md`), the tape is risk-off and beta is 2.5.
- The quality of the setup improves on a fill at 186-188, or on a confirmed daily close above 205.
- Passing is equally defensible.

## Shares vs a long call (qualitative; the main session will pull quotes)

These figures are my **inference/estimates, not quotes**.

**Estimated cost:**
- Realized volatility is 62-75% (computed: 6-month 62.3%, 20-day 74.6% per `ANET-quant.md`). Implied volatility is plausibly ~50-65%, given VIX 23-25 and VIX9D above spot (`01-market.md`).
- With the rule of thumb ATM premium ≈ 0.4·S·σ·√T, a **~40 DTE ATM call (190 strike)** would cost about **$12-15 per share, or $1,200-1,500 per contract**. That is **more than the whole account**.
- A ~205 strike call might cost about $5-8 ($500-800), which is **50-80% of the account** on one binary bet. That breaks the mandate in `trading/rules.yaml` ("avoid putting the whole account into one binary bet").

**Theta:**
- ATM theta is roughly premium / (2·DTE): about **$0.15-0.20 per share per day, or ~$15-20 per contract per day** at 40 DTE. It accelerates under 21 DTE.
- A 1-4 week chop in a range (ADX 14) bleeds premium while the shares just wait.

**IV / vega:**
- Buying after a 15-point range day and ahead of a Fed/ECB/BoJ/MU/quad-witching week likely means paying elevated IV.
- A reach to T1 with IV falling (IV crush) can leave the call's gain well short of the share move.
- Today's event premium (VIX9D above VIX) points the same way.

**Gap risk:**
- The call's loss is capped at the premium, which helps with the -6% gap tail.
- But that capped loss is still about $500-1,500, versus ~$12-26 for 1 share.
- A long call has no close-basis stop discipline unless one is set by premium.

**Rules:** Level 2 allows long calls and puts, covered calls and cash-secured puts only, so a debit spread that would cut cost and vega is **not** permitted (`trading/rules.yaml`).

**View:** **shares are clearly better** for this account and setup. A call fits only if the main session finds a liquid contract costing ≤ ~$150-200 with a tight spread. That is unlikely at ~40 DTE near the money on a $190, 60%+ volatility stock. Even then it would effectively be a lottery position (an OTM strike above 205 that needs the breakout), not a substitute for the planned range trade.

## Tauric usage (this agent)

- Calls: 0. Rate-limit rejections: 0.
- The balance sheet and risk factors were already covered by the saved report and thesis, dated as above.
