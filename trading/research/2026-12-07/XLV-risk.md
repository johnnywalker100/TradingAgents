# XLV risk analysis, 2026-12-07 (Mon)

Research only. No orders. No Robinhood tool was called.
Question: what could make a 1-4 week long swing entry lose today, how much, which events land in that window, how each would show early, and where the trade is invalidated.

**Sources.** Daily bars: Tauric `get_security_history` for XLV and SPY (`split_dividend_adjusted`), window **2025-12-05 to 2026-12-04**. That is 251 bars and 250 daily returns. The 12-04 bar is `unsettled` but `session_complete`, and `stale:false`. Today's price is 185.45, from 01-market.md (Robinhood quote, 14:46Z). Metrics were computed with `python3 -I`. News comes from Tauric `search_news` and `list_news`, pulled 2026-12-07 at about 14:55Z. Other inputs: the Tauric thesis (raw/XLV-thesis.json) and the 01/02 briefs.

## 1. Price risk (window 2025-12-05 to 2026-12-04 unless stated)

| Measure | Value | Note |
|---|---:|---|
| 1-day 95% VaR, historical | **-1.46%** | Parametric estimate is -1.80% |
| 1-day 95% expected shortfall | **-1.92%** | Mean of the 13 worst days |
| Worst single day | -2.52% (2026-09-08) | Best day was +3.51% (2026-08-19) |
| Volatility, annualized: 1y / 60d / 20d | 17.3% / 19.3% / **21.2%** | The 20d window runs 11-05 to 12-04. Short-term volatility is **elevated** against the 1y level. |
| Worst 5-day return (close to close) | **-6.15%** (11-13 to 11-20) | The 5th percentile of 5-day returns is -3.04% |
| Worst 20-day return | **-10.21%** (02-27 to 03-27) | The 5th percentile of 20-day returns is -4.91%, and the median is +1.55% |
| Deepest drawdown | **-10.47%**, from 158.24 (02-27) to 141.67 (04-29) | **Recovered** on 2026-06-26, 41 sessions after the trough |
| Distance from 1y closing high | -2.27% (189.66 on 11-04) | |
| Beta vs SPY, 1y | **0.27** (correlation 0.23) | Over 60d: beta 0.29, correlation 0.31 |

Beta is low and so is the correlation. Most of XLV's risk in this window came from inside the sector, from pharma and insurer policy news, rather than from the index. The 11-13 to 11-20 drop of -6.15% was the worst 5-day stretch of the year. It lined up with the CMS "CRUSH" proposal (11-16) and the CMS Medicare Advantage payment proposal (11-20). The data show the sector's own events move it more than a Fed shock does.

**Historical frequency of declines within 20 sessions.** This counts how often the intraday low fell X% below a given close at some point in the next 20 sessions, using all 231 start dates in the window.

| Decline | Intraday touch | On a close basis |
|---|---:|---:|
| -3% (the planned stop distance) | 34.2% | 25.5% |
| -5% | 10.0% | 9.1% |
| **-7%** | **3.9%** | 3.9% |
| -10% | 0.4% | 0.4% |

**Which came first, stop or target, within 20 sessions** (same window; on a day that touched both, the stop is counted first):
- Entry 185.45, stop 179.9 (-3.0%), target 190.2 (+2.6%): the stop came first 32% of the time, the target 63%, and neither 5%.
- Entry 184.0, stop 179.9 (-2.2%), target 190.2 (+3.4%): stop first 44%, target first 48%, neither 8%.

*Caveat:* XLV rose about 23% over this window. These base rates come from an uptrend and probably overstate how often the target is reached. That is an inference.

## 2. Balance-sheet risk
This is not applicable at the fund level, because XLV is an ETF with no issuer financials. The Tauric report says "No SEC financial data is available for this security." The real exposure is **concentration**. LLY is 16.8% of the fund, and the top five holdings (LLY, JNJ, ABBV, MRK, UNH) are about 44.5% (fool.com, 2026-11-30). So one large holding's news can move XLV by about 1-2% (inference). I did not pull holdings-level balance sheets.

## 3. Event risk inside the window (12-07 to about 01-04)

| Date | Event | Why it matters for XLV | How it would show early |
|---|---|---|---|
| Dec 8 | SpaceX lockup expiry | Indirect. It hits QQQ supply. A tech flush could *help* XLV's rotation bid (inference). | XLK/QQQ weak while XLV holds up: rotation intact |
| **Dec 9** | FOMC, with a +25bp hike priced | Low beta (0.27) means limited direct impact. A 50bp surprise (Waller floated it, 11-18) would hit everything. | 10Y yield above about 5.1%, VIX above 25 |
| **Dec 10** | November CPI (core PCE 3.3%, CPI about 4% in Oct) | A hot print adds hike odds. XLV's forward P/E of about 22 (Tauric thesis) is rate-sensitive. | 2Y yield jumps, and XLV fails to hold 184 (20d) |
| **Dec 11-12** | Funding lapse, shutdown from 12:01am Sat Dec 12 | The funding package carries health riders. Democrats want to extend ACA tax credits and reverse Medicaid cuts (Fiscal Times, 12-02). Inference: a deal could help hospitals and managed care, while a lapse delays CMS work. | Headlines on a megabill or CR passing (Thune filed cloture, 12-03) |
| Ongoing | **Medicare Advantage policy**: the CMS CRUSH audit rule (floated 11-16), and the CMS MA payment proposal (11-20) of more than $100B in cuts over 10 years starting 2031 (247wallst, 11-29). Leerink estimates UNH 4-star-plan members falling from 68% to 9%. | UNH is a top-5 holding. UNH fell -13% over the month to 12-02 (247wallst, 12-02). | UNH/HUM/CVS fresh lows. The 11-20 low of 176.71 is the sector's line in the sand. |
| Ongoing | **PBM / vertical integration**: Break Up Big Medicine Act (Warren-Hawley); CVS breakup criticized (11-29); FTC "close to settling" with UNH on PBM | A settlement would likely be a relief event; a bill advancing would be a negative (inference). | Committee markup notices; UNH and CVS gap moves |
| Ongoing | Post-midterm shift toward Democrats raises drug-pricing and insurer scrutiny (fool.com, 11-30) | This is a slow-moving risk to the sector multiple | LLY, MRK and ABBV move down together on policy headlines |
| ~Dec 18 | Quad witching | Volume and pin noise | none needed |
| ~Dec 21-22 | XLV quarterly ex-dividend (inference from its usual December schedule; not fetched) | The price drops by about 0.4% on the ex-date, which is not a loss on a total-return basis | none |

**What the data cannot speak to:** any trial or regulatory readout for LLY or other holdings in December (not fetched), and a date for a vote on the Break Up Big Medicine Act (none found). No holdings earnings fall in the window; large-cap pharma reports in late January (inference).

## 4. Invalidation and sizing
- **The stop is rules-compliant.** A daily close below **179.9** is -3.0% from 185.45 and -2.2% from 184, well inside the 7% maximum. It sits below the 12-01 low of 180.56. The deeper structural level is 176.71 (11-20 low). A close below that would mean the policy selloff is resuming.
- **Gap-through risk is small.** The worst day in the window was -2.52%. A gap from about 181 through the 179.9 close-stop would most likely cost 3-4% in total, not 7%. That is inference from the window.
- **Dollars on a $250 position** (1.35 shares at 185.45): a loss at the stop is about $7.50. The 1-day 95% VaR is about $3.65 and the expected shortfall about $4.80.
- **Reward to risk at 185.45 is under 1:1.** The stop is 3.0% away and the 190.2 target only +2.6%. A limit near 184 improves it to about 1.5:1. The tradeoff is that the stop gets hit first more often (44%), because the stop is tighter.

## 5. Verdict
**Acceptable risk, the lower-risk name of the two.** The tail is small (95% VaR -1.5%; a -7% move within 20 sessions happened only 3.9% of the time in this window). Beta is low, so the macro binaries (FOMC, CPI, shutdown) are second-order. The main risk is **sector-specific policy headlines** (Medicare Advantage, PBM, drug pricing) arriving through UNH and CVS, plus short-term volatility running above normal (20d 21% vs 17% for 1y). Use a limit near 183.5-184.5 rather than paying 185.45. The stop is a **daily close below 179.9**. Early warning signs are UNH making new lows or a close below the 20d (about 184.2) right after CPI.
