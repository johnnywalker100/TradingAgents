# SHOP risk analysis, 2026-12-08 (Tue)

Research only (paper mode). No Robinhood tool was called and no order was placed, changed or cancelled.
Question: is SHOP a good 1-4 week long swing entry today on risk grounds, how much could a $250 position lose, and where is it invalidated?
This updates `2026-12-07/SHOP-risk.md`. It does not repeat it.

**Sources (all Tauric).**
- Daily bars: `get_security_history` for SHOP and SPY (`split_dividend_adjusted`, `stale:false`), window **2025-12-08 to 2026-12-07**. That is 251 bars and 250 returns. The 12-07 bar is `unsettled` with `session_complete:true`.
- Quote: `get_security_quote` at 14:51:50Z on 12-08. Last 151.84, open 147.68, low 146.20, high 152.00, previous close 147.02.
- News: `list_news` (instrument SHOP, since 12-07 00:00Z) and `search_news`, both pulled about 14:51Z on 12-08.
- Filings: `list_security_filings`, through 12-04. `list_security_insider_transactions` returned **no rows** since 11-01, although a Form 4 dated 11-13 appears in the filings list. That looks like a coverage gap, so the data cannot answer the insider question.
- Balance sheet: carried from the 12-07 risk file (10-Q for the quarter ended 2026-09-30, accession 0001594805-26-000068). No new periodic filing has appeared since.
- Metrics were computed with `python3 -I` in the scratchpad from the bars above.

## 1. Price risk (window 2025-12-08 to 2026-12-07)

| Measure | Value | Note |
|---|---:|---|
| 1-day 95% VaR, historical | **-6.06%** | Parametric -6.20%. Excluding the 4 earnings days it is -5.73% |
| 1-day 95% ES | **-8.16%** | Mean of the 12 worst days. Excluding earnings days it is -7.06% |
| 1-day 99% VaR / ES | -8.74% / -12.69% | |
| Worst / best day | -15.62% (05-05, earnings) / +16.98% (08-05, earnings) | Worst day outside earnings: -9.77% (02-03) |
| Volatility, annualized: 1y / 60d / 20d | **60.2%** / 57.1% / 57.6% | Unchanged from yesterday |
| Beta vs SPY: 1y / 60d | **1.67** (correlation 0.42) / **1.78** (correlation 0.63) | Recent market sensitivity is higher |
| 5-day return, 5th percentile / worst | -12.8% / -22.6% | |
| 20-day return, 5th percentile / median | -24.2% / -1.1% | The stock drifted down over the window (-7.2%) |
| Max drawdown | **-44.2%**, 170.83 (2025-12-26) to 95.40 (2026-05-13) | Recovered 10-09 |
| Touched -7% within 20 sessions | **67%** of 231 start dates | -5%: 76%, -10%: 55% |

**Dollars on $250** (1.65 shares at 151.84): the 1-day VaR is about **-$15.2**, the ES about **-$20.4**, and the worst day in the window would have cost **-$39**.

### Gap risk through the stop
- Opening gaps of -3% or worse happened on 10 of 250 days. Gaps of -5% or worse happened only twice, and **both were earnings**: 05-05 (-9.0%) and 11-03 (-12.7%). The worst gap outside earnings was **-4.9%** (11-25). The 5th percentile of opening gaps is -2.95%.
- **The next earnings are on 2027-02-10, outside the 20-session window.** The extreme gap-through tail (fills of -13% to -17%) comes only from earnings windows.
- Stop simulation: entry at each close in the window, a relative stop and target, 20 sessions, and a stop filled at the lower of the open and the stop. A day that touches both counts as a stop. The base rates come from a high-volatility year that drifted down.

| Scenario (entry / stop / target) | Stop first | Target first | Fills gapped past the stop | Worst fill | Mean stop loss | EV per trade |
|---|---:|---:|---:|---:|---:|---:|
| 151.8 / **141.2 (-7%)** / 162 (+6.7%), all windows | 53% | 45% | 14 of 123 | -13.4% | -7.18% | -0.77% |
| same, **excluding windows that contain earnings** (n=151) | **44%** | **54%** | 6 of 67 | **-8.75%** | -7.07% | **+0.47%** |
| 151.8 / **145.9 tech (-3.9%)** / 162, excluding earnings | 62% | 38% | 8 of 93 | -4.90% | -3.92% | +0.16% |
| 148 / 137.6 (-7%) / 162 (+9.5%), excluding earnings | 54% | 40% | 7 of 82 | -8.75% | -7.08% | -0.02% |
| 151.8 / 141.2 / 174.6 (rule +15%), excluding earnings | 56% | 33% | 7 of 85 | -8.75% | -7.06% | +0.99% |

**Read.** Because no earnings fall inside the window, the realistic loss at a 7% stop is about **-7% to -9%, or $17.5 to $22 on $250**. A loss far beyond the stop (-13% or worse) is an earnings phenomenon. The trade is still close to a coin flip, with an EV between -1% and +1% depending on the sample. The tighter stop at 145.9 (below today's low) is hit first 62% of the time, so SHOP's normal noise is wider than any technical stop under 4%.

## 2. Today's tape (Tauric quote, 14:51Z)
SHOP opened at 147.68 and **traded down to 146.20, below yesterday's close of 147.02**, then reversed to 151.84 (+3.3%). Yesterday's gap was tested and held in the first 20 minutes, which is better than the fade the 12-07 file warned about. That is an inference from a 20-minute sample.

The stock is now back under the 152.5-156.2 resistance zone (02-sweep-stocks) and the 50-day at 153.8, where it stalled on 11-04 (153.72) and 12-07 (156.24).

## 3. Balance sheet (carried from the 12-07 file; 10-Q for the quarter ended 2026-09-30)
Cash plus marketable securities are about **$4.73B**. The current ratio is about 4.9x. No debt line is reported. Q3 operating cash flow was +$818M and buybacks were $562M. **The balance-sheet risk is negligible.**

The real risk is the valuation: about 87x trailing P/E (ibtimes, 12-07) and a market cap of $194.8B (Tauric quote). An 87x P/E heading into a rate-**hike** week is the main channel of risk.

## 4. Events and catalysts in the window (12-08 to about 01-06)

| Date | Event | Why it matters for SHOP | Early signal |
|---|---|---|---|
| 12-07 (resolved) | **The catalyst for yesterday's +7% is now identified.** Meta launched its Muse AI agent in the EU with Shop Pay checkout built in (ibtimes 12-07, 15:30Z; MS Overweight on META). Yesterday's file listed the cause as "unconfirmed". | The rally rests on a narrative. Triple Whale data show AI agents placed about **1 in 6,150 orders (0.02% of revenue)** on Black Friday (Search Engine Journal, 12-07). If Muse take-up headlines disappoint, that premium can come out quickly (inference). | A META reversal or EU regulatory pushback on Muse |
| **12-09 Wed** | FOMC, a 25bp **hike** about 95% priced (01-market). Futures imply more hikes in 2027. | A long-duration 87x stock with beta 1.8 is the most rate-sensitive kind in the book. A hawkish dot plot means 1.8 times the SPY move. | 10Y back above 5.05-5.1%; QQQ loses the 12-07 low |
| **12-10 Thu** | November CPI | Same rate channel | Hot core print, 2Y up 10bp or more |
| **12-11/12** | Funding lapse at 12:01am Sat 12-12. House Freedom Caucus opposes the Senate's mega-omnibus (Fiscal Times, 12-08). The likeliest outcome is a narrow extension into March (newser, 12-08). | Indirect: holiday travel and consumer confidence. Small for SHOP (inference). | A CR passing defuses it |
| ~12-18 | Quad witching | Pinning and volatility | none needed |
| Ongoing | **Holiday spending normalising.** Adobe: Cyber Monday online spend +9.5% and 5-day spend +9.9% (rttnews, 12-07). SHOP's +24% BFCM is far ahead of that and already priced in (inference). | A December slowdown in retail sales or card data | Weak retail or card data |
| Ongoing | **Insider and supply overhang.** Form 144 notices on 12-01 (2) and 12-04, plus the S-3ASR shelf of 11-03 (filings list). | Selling into strength. The sizes were not read, and the insider-transactions feed returned nothing. **The data cannot speak to this.** | New Form 144 or Form 4 filings after this rally |
| Ongoing | Tariffs and de minimis, SMB merchant health (10-K risk factors), data class action | Slow-moving; unlikely to resolve inside the window | Trade headlines |
| 2027-02-10 | Q4 earnings | **Outside the window**, but within 9 sessions of a 20-session max hold that starts in late January | n/a |

## 5. What would make it lose, and how it would show early
1. **Macro de-rating on FOMC or CPI (the most likely, inference).** At beta 1.8, a 2% SPY drop means about -3.5% for SHOP. Early sign: a close back below **146.2** (today's low and the 12-07 close area) during 12-09 or 12-10.
2. **Rejection at the 152.5-156.2 resistance and 50-day 153.8.** This has happened twice already (11-04, 12-07). Early sign: an intraday push above 153 that closes below 150.
3. **The Muse narrative fades** and the stock retraces to the pre-gap base of 140.9-141.7 (the 20-day and the 12-03/04 closes). That is where a 7% stop from about 151.8 sits (141.2), so a full gap fill would stop the trade out.
4. **Gap through the stop.** Outside earnings this has been bounded at about -8.75% on a fill (-4.9% worst opening gap). Probability is low but not zero, and it is concentrated around 12-09 and 12-10.

## 6. Invalidation, sizing and verdict
- **Rule-compliant stop:** 7% below the fill. From 151.8 that is **141.2**, and from 148 it is **137.6**. A technical close-stop below **140.9** (the 20-day) is effectively the same level from a 151.8 fill.
- **A tighter technical stop of 145.9** (below today's low) is hit first 62% of the time over 20 sessions. Today it is noise-level and not recommended.
- **Loss at the stop on $250:** about $17.5, or about $22 with a gap. That is well inside the $75 daily-loss limit.
- **Thesis invalidation:** a daily close below **140.9** (the 20-day; the base that the Muse gap launched from). The structure is broken below 137.5 (12-03 low).

**Verdict: CONDITIONAL. Risk acceptable in size, unattractive in timing.**
- The tail is bounded: earnings are outside the window, the balance sheet is strong, and a -7% stop costs about $17.5-22.
- **Do not open the position before FOMC and CPI.** A beta-1.8, 87x name has two binary macro events in the next two sessions. Over 20 sessions it touches -7% two-thirds of the time, and today's price is right under the 152.5-156 resistance.
- **Preferred:** a limit of **146-148 placed after CPI (12-10)**, with the stop at 7% (about 136-137.6), or alternatively a close above **156.3** on volume after CPI.
- **Early warning:** a close below 146.2 on 12-09 or 12-10, QQQ losing the 12-07 low, or 10Y above 5.1%.
- **Combined book:** a $250 SHOP position plus a $250 XLV position has a 1-day 95% VaR of about -$16.6 and an ES of about -$21.8 (window above; correlation 0.19 over 1y and 0.38 over 60d). SHOP dominates the risk, at about 90% of the combined variance (inference from the volatilities).

Tauric calls this run (shared across the SHOP and XLV files): 11.
