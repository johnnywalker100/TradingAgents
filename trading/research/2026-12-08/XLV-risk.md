# XLV risk analysis, 2026-12-08 (Tue)

Research only (paper mode). No Robinhood tool was called and no order was placed, changed or cancelled.
Question: is XLV a good 1-4 week long swing entry today on risk grounds, how much could a $250 position lose, and where is it invalidated?
This updates `2026-12-07/XLV-risk.md`. It does not repeat it.

**Sources (all Tauric):**
- **Daily bars:** `get_security_history` for XLV and SPY, `split_dividend_adjusted`, `stale:false`. Window **2025-12-08 to 2026-12-07**: 251 bars and 250 returns. The 12-07 bar is `unsettled` with `session_complete:true`.
- **Quote:** `get_security_quote`, 14:51:51Z on 12-08. Last 185.13, open 185.13, low 184.69, high 185.93, previous close 185.34.
- **News:** `list_news` (topic healthcare, from 12-06) and `search_news` (Medicare Advantage/PBM/drug pricing from 12-04; shutdown from 12-05). Both pulled about 14:51Z on 12-08.
- **Calculations:** `python3 -I` in the scratchpad.

## 1. Price risk (window 2025-12-08 to 2026-12-07)

| Measure | Value | Note |
|---|---:|---|
| 1-day 95% VaR, historical | **-1.46%** | Parametric -1.69%; last-60d VaR -1.41% |
| 1-day 95% ES | **-1.96%** | Mean of the 12 worst days |
| 1-day 99% VaR / ES | -2.20% / -2.51% | |
| Worst / best day | -2.52% (09-08) / +3.51% (08-19) | |
| Volatility, annualized: 1y / 60d / 20d | 17.2% / 19.2% / **20.8%** | Short-term volatility is still above the 1y level |
| Beta vs SPY, 1y / 60d | **0.26** (correlation 0.23) / 0.30 (correlation 0.31) | Driven by its own sector more than by the index |
| 5-day return, 5th percentile / worst | -3.0% / -6.15% (11-13 to 11-20, the CMS policy selloff) | |
| 20-day return, 5th percentile / median | -4.9% / +1.5% | The window drifted **+24.4%**, so the base rates have a bullish bias |
| Max drawdown | -10.5%, 158.24 (02-27) to 141.67 (04-29) | Recovered 06-26 |
| Touched within 20 sessions | -3%: 35%, -5%: 10%, **-7%: 4%**, -10%: 0% | |

**Dollars on a $250 position** (1.35 shares at 185.13): 1-day VaR about **-$3.65**, ES about **-$4.90**, worst day in the window **-$6.30**.

### Gap risk through the stop
- **No opening gap of -2% or worse in the whole window.** The worst opening gap was -1.96%, and the 5th percentile of gaps is -1.01%.
- On a close-based stop near 179.9, the realistic slippage past the stop is under about 1.5 points. The worst simulated stop fill for a -3.1% stop was -4.4%, about $11 on $250.
- **Gap-through risk is negligible on macro events.** The tail would come from a policy headline on a top holding (LLY 16.8%, top five about 44.5%, per the 12-07 file), and even then the window's worst day was only -2.5%.

### Stop and target simulation
Method:
- Entry is at each close in the window, with the stop and target set as percentages of the entry.
- Each trade runs 20 sessions.
- A stop fills at the lower of the open and the stop.
- A day that touches both stop and target counts as a stop.

| Scenario (entry / stop / target) | Stop first | Target first | Neither | Worst fill | EV per trade |
|---|---:|---:|---:|---:|---:|
| 185.6 / **179.9 tech (-3.1%)** / 191.5 (+3.2%) | 30% | 58% | 11% | -4.42% | +0.91% |
| 184.5 / 179.9 (-2.5%) / 189.7 (+2.8%) | 40% | 57% | 3% | -3.10% | +0.58% |
| 185.6 / 172.6 (**-7% rule max**) / 195 (+5.1%) | 4% | 38% | 58% | -7.17% | +1.66% |
| 184.5 / 171.6 (-7%) / 212.2 (+15% rule target) | 4% | 0% | 96% | -7.17% | -0.27% |

**Read:**
- The +15% rule target is out of reach for XLV within 20 sessions: it was hit 0% of the time.
- A realistic target is **189.7-191.5** (the 11-04 closing high is 189.66, and the 52-week high is 192.32).
- The positive EVs above come from a window that rose 24%. They are probably overstated (inference).

## 2. Today's tape (Tauric quote, 14:51Z)
- XLV is flat at 185.13 (-0.1%) in a narrow range of 184.69-185.93.
- It is lagging today's risk-on rotation into XLK and XLC (01-market).
- MACD has just crossed below its signal line (brief).
- The 20-day is at 184.25, and price is sitting just above it.

## 3. Balance sheet
**Not applicable at fund level.** XLV is an ETF and has no issuer statements. Holdings-level balance sheets were not pulled, so the data cannot speak to them. The risk sits in concentration: LLY plus the top five holdings make up about 44.5% of the fund (carried from the 12-07 file).

## 4. Events in the window (12-08 to about 01-06)

| Date | Event | Why it matters for XLV | Early signal |
|---|---|---|---|
| **12-08 (today)** | J&J investor day. Expects double-digit operational sales growth in 2029, and 17 products with peak sales of $5B or more (CNBC, 12-08 14:08Z). Canaccord upgraded EW to buy, and UBS raised its GEHC target (same source). | A top-5 holding has a positive company event today. That is a mild support. | JNJ reaction today |
| **12-09 Wed** | FOMC, with a 25bp hike priced | Beta 0.26, so the direct hit is small. A 50bp surprise would hit everything, though XLV's 1y worst day is only -2.5%. | VIX above 25; 10Y above 5.1% |
| **12-10 Thu** | November CPI | Sector forward P/E of about 22 (12-07 file). Second-order. | XLV closes below 184.25 (20-day) after the print |
| **12-11/12** | Funding lapse at 12:01am Sat 12-12. Republicans are split: the Senate wants a mega-omnibus, while the House Freedom Caucus wants a standalone bill (Fiscal Times, 12-08). A narrow extension into March looks likeliest (newser, 12-08). Iran-war funding is the main sticking point. | **Health riders** (ACA credits, Medicaid) could ride on an omnibus. A deal could help hospitals and managed care, while a lapse would delay CMS work (inference, carried). | Whether a CR or an omnibus passes by Friday |
| ~12-18 | Quad witching | Noise | none |
| ~mid/late Dec | Quarterly XLV ex-dividend, about 0.4%. Inferred from the usual schedule, not fetched. | A price drop on the ex-date, not a total-return loss. It shifts a close-based stop by about 0.7 points. | none |
| Ongoing | **Medicare Advantage policy.** Only 37% of MA contracts earned 4+ stars for 2027, down from 44%. At least 18 insurers have sued over ratings ($4.3B at stake). UNH is exiting 140 counties (Weiss, prnewswire, 12-04). DOJ broker-kickback allegations against Aetna, Elevance and Humana. On the other side, Humana raised FY EPS guidance to at least $9.50 (fool.com, 12-06), and the House passed an MA prior-authorization overhaul (12-04). | The CMS-driven 11-13 to 11-20 selloff (-6.15% over 5 days) was the window's worst stretch. A new CMS action is the most likely loss trigger. | UNH, HUM and CVS make new lows; XLV fails at 180.56 |
| January 2027 | **Democrats take control of the House and Senate** (hotair 12-04, Fiscal Times 12-08). Progressive groups' oversight list names LLY and JNJ over their 'Trump Rx' pricing deals. | Drug-pricing and insurer scrutiny is a slow-moving pressure on the sector's multiple. It could start pricing in late December (inference). | LLY, JNJ, MRK and ABBV fall together on policy headlines |
| Ongoing | LLY concentration. Ahead of the 12-08 session LLY was up 33% YTD and about 3.5% below its 52-week high. Realized prices fell 15% in Q3 (247wallst, 12-08). A Scotland SMC rejection of pirtobrutinib is immaterial. | LLY is 16.8% of the fund, so a 6% LLY drop moves XLV about 1%. | An LLY reversal from near its highs |

**What the data cannot speak to:** December FDA or trial readouts for top holdings (not fetched), any date for a CMS final rule, and whether a health rider ends up in a funding deal.

## 5. What would make it lose, and how it would show early
1. **Policy shock through managed care or pharma.** This is the dominant risk, and the window shows it: the worst 5-day stretch was CMS-driven. Early sign: UNH or HUM making fresh lows, or a close below **180.56** (12-01 low).
2. **Rotation out of defensives.** If today's risk-on flip continues after FOMC and CPI, money leaves low-beta health care for tech. XLV lagging today hints at this (inference). Early sign: XLV underperforming SPY by more than 1 point over two or three sessions, and MACD staying below its signal.
3. **Momentum stall.** MACD crossed down while price sits just over the 20-day. A failure at 189.66 or a close below 184.25 would turn this into a range trade between 180 and 190.

## 6. Invalidation, sizing and verdict
- **Stop:** a daily close below **179.9**, under the 12-01 low of 180.56. That is -2.8% from 185.13, well inside the 7% rule.
- **Structural invalidation:** a close below **176.71** (11-20 low), which would mean the policy selloff is resuming.
- **Loss at the stop on $250:** about **$7**, or about $11 in a worst-case gap. A 7%-stop variant risks $17.5 but has been touched only 4% of the time.
- **Reward to risk** at 185.1 to a 190-191.5 target is about 1.0-1.3:1. A fill at 183.5-184.5 lifts it to about 1.5-2:1.

**Verdict: YES, conditional on price. This is the lower-risk name of the two.**
- The tail is small: 95% VaR is -1.5%, there was no gap of -2% or worse in a year, and beta is 0.26. The FOMC, CPI and shutdown binaries are second-order.
- The risk is sector policy (Medicare Advantage, drug pricing under a Democratic Congress from January) and a rotation away from defensives.
- **Entry:** a limit of **183.5-184.5**, near the 20-day, rather than paying 185+. Waiting through CPI costs little given the low beta.
- **Stop:** a close below 179.9. **Target:** 189.7-191.5.
- **Early warning:** UNH or HUM making new lows, a close below 184.25 after CPI, or XLV lagging SPY by more than 1 point over two or three sessions.
- **Combined with SHOP:** 1-day 95% VaR for $250 in each is about -$16.6. XLV adds little risk (1y correlation 0.19).

Tauric calls this run (shared across the SHOP and XLV files): 11.
