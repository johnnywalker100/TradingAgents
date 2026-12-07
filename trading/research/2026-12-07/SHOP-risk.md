# SHOP risk analysis, 2026-12-07 (Mon)

Research only. No orders. No Robinhood tool was called.
Question: what could make a 1-4 week long swing entry lose today, how much, which events land in that window, how each would show early, and where the trade is invalidated.

**Sources.** Daily bars: Tauric `get_security_history` for SHOP and SPY (`split_dividend_adjusted`), window **2025-12-05 to 2026-12-04**. That is 251 bars and 250 returns. The 12-04 bar is `unsettled` but `session_complete`, and `stale:false`. Today's price is about 154.7 (+9.2% vs the 141.67 close), from the 02-sweep Tauric movers at 14:47Z. Statements: Tauric `list_security_financials`, from the 10-Q for the quarter ended 2026-09-30 (accession 0001594805-26-000068, accepted 2026-11-03). Risk factors: 10-K FY2025 (0001594805-26-000007, filed 2026-02-11). The 10-Q incorporates its risk factors by reference. Filings list and news were pulled 2026-12-07 at about 14:55Z. Metrics were computed with `python3 -I`.

## 1. Price risk (window 2025-12-05 to 2026-12-04 unless stated)

| Measure | Value | Note |
|---|---:|---|
| 1-day 95% VaR, historical | **-6.06%** | Parametric estimate is -6.25%. That is 4x XLV. |
| 1-day 95% expected shortfall | **-8.00%** | Mean of the 13 worst days |
| Worst / best single day | -15.62% (2026-05-05) / +16.98% (2026-08-05) | Both were earnings reactions |
| Volatility, annualized: 1y / 60d / 20d | **60.3%** / 57.1% / 58.6% | 20d window: 11-05 to 12-04 |
| Worst 5-day return (close to close) | **-22.56%** (01-29 to 02-05) | The 5th percentile of 5-day returns is -12.8% |
| Worst 20-day return | **-33.41%** (01-08 to 02-06) | The 5th percentile is -24.2%, and the median is -0.67% |
| Deepest drawdown | **-44.16%**, from 170.83 (2025-12-26) to 95.40 (2026-05-13) | **Recovered** 2026-10-09, about 5 months after the trough |
| Distance from 1y closing high | -20.95% at the 12-04 close (179.22 on 10-12); about -13.7% at 154.7 | |
| Beta vs SPY, 1y | **1.69** (correlation 0.42) | Over 60d: beta **1.82**, correlation **0.65**. Market sensitivity has risen recently. |
| Window drift | 161.08 to 141.67 = -12.1% | The base rates below come from a down-drifting, high-volatility year |

**Historical frequency of declines within 20 sessions.** This counts how often the intraday low fell X% below a given close at some point in the next 20 sessions, over 231 start dates.

| Decline | Intraday touch | On a close basis |
|---|---:|---:|
| -3% | 81.8% | 74.0% |
| -5% | 75.3% | 66.2% |
| **-7% (the rule-max stop)** | **66.2%** | **57.6%** |
| -10% | 54.1% | 47.2% |
| -11.5% (the proposed 137.0 stop from 154.7) | 46.8% | 43.3% |

In this window, a 7% stop on SHOP was touched within 20 sessions about **two times out of three**. SHOP's normal 20-day range is wider than the account's maximum stop. That is the main structural risk of this trade.

**Which came first, stop or target, within 20 sessions** (same window; on a day that touched both, the stop is counted first):
- 154.7 / stop 137.0 (-11.4%) / target 162 (+4.7%): stop first 33%, target first 66%. Reward to risk is about 0.4:1, and the stop breaks the rules.
- 154.7 / **stop 143.87 (-7.0%)** / target 162: stop first **42%**, target first 58%. Reward to risk is 0.67:1.
- 148.0 / **stop 137.7 (-6.96%)** / target 162 (+9.5%): stop first **63%**, target first 33%, neither 4%. Reward to risk is 1.36:1.

**Gap behaviour in the window.** There were 4 gap-ups of 5% or more. Two filled the prior close within 1 day: 02-11 (earnings) and 04-08. One came within 2 cents of filling (11-23 gap, low 123.74 vs the prior close 123.72). One never filled (08-05 earnings gap, +21.7%). After each gap the stock still traded **at least 7.4% below the gap-day open** within 20 sessions; the four gaps fell 24.5%, 16.5%, 7.4% and 8.7%. The sample is small (n=4), but buying the gap open has meant sitting through a drawdown deeper than the stop. Today's gap-fill level is **141.67**, the 12-04 close.

## 2. Balance-sheet risk (10-Q, 2026-09-30)
- Liquidity: cash $1.868B plus current marketable securities $2.859B = **$4.73B**. Current assets are $7.786B against current liabilities of $1.602B, a **current ratio of about 4.9x**.
- Leverage: no debt line is reported (Tauric shows the "Debt, Current" and "Long-Term Debt" lines with no value). Total liabilities are about $1.92B, derived as assets of $14.664B minus equity of $12.749B.
- Cash flow, Q3 2026: operating cash flow **+$818M**, capex $2M, buybacks $562M. There is no cash burn.
- **Read: balance-sheet risk is negligible** for a 1-4 week trade. The risk is in the valuation (about 87x P/E and about 65x FCF, per the Tauric thesis), not in solvency.
- Supply and insider overhang: an **S-3ASR** automatic shelf registration was filed 2026-11-03, alongside three **Form 144** notices of proposed insider sales (12-01 twice, 12-04). Selling into today's strength is possible (inference). The sizes were not read.

## 3. Event risk inside the window (12-07 to about 01-04)

| Date | Event | Why it matters for SHOP | How it would show early |
|---|---|---|---|
| **Today** | Gap of +9.2% to about 154.7, into the 50d (153.68) and the 11-04 high (153.72) | **The cause is unconfirmed.** Tauric news since 12-04 shows only re-reports of the record BFCM figures ($18.1B, +24%, published 12-06). The BFCM release came out 12-01 (8-K item 7.01 that day, inference). There is no upgrade on CNBC's 12-07 analyst-calls list. A gap without a new catalyst is more likely to fade (inference). | A close back below 150 today or tomorrow; failure to hold above 153.7 |
| Dec 8 | SpaceX lockup (~797.6M shares, ~2.7% of QQQ) | Growth and tech supply pressure. Beta 1.8 (60d). | QQQ down more than 1% |
| **Dec 9** | FOMC, +25bp to 4.00-4.25% priced; futures imply 2 more hikes by June 2027 | A long-duration, high-multiple stock is the most rate-sensitive kind. A hawkish dot plot would be a direct hit. | 10Y yield above 5.1%; QQQ breaks 652 (12-04 low) |
| **Dec 10** | November CPI (Oct about 4%) | Same channel. Inflation of 3.8% also means real BFCM growth is lower than the nominal figures (Canopy, via 12-06 article). | Hot core print, 2Y yield up 10bp or more |
| **Dec 11-12** | Shutdown risk | Indirect, through consumer and travel confidence. Small for SHOP (inference). | none specific |
| ~Dec 18 | Quad witching | Volatility in a high-options-interest name | none needed |
| Ongoing | **Consumer and holiday trend data** | Bank of America Institute reports trading down at its highest since 2021, and private label at a record 23.7% unit share (12-06). Deutsche Bank: Black Friday's share of Q4 GMV is shrinking (thesis). | Weak December retail sales or card data |
| Ongoing | **Tariffs and trade** | 10-K risk factors name tariffs, trade measures and SMB merchant fragility. A Supreme Court ruling ordered $166B in tariff refunds (11-13), a relief for merchants. Section 301 tariffs remain (01-market). No new de minimis headline was found this month. | New tariff or de minimis headlines; cross-border share is 17% of BFCM orders |
| Ongoing | Data-collection class action (CA federal judge refused to dismiss; thesis) | A slow legal process, unlikely to resolve in the window | none |
| 2027-02-10 | Q4 earnings | **Outside the window.** Earnings drove the biggest moves in the window (-15.6%, +17.0%). | n/a |

**What the data cannot speak to:** the actual reason for today's gap, the size of the Form 144 sales, and options positioning or short interest (none fetched).

## 4. Invalidation and the stop

- **The proposed 137.0 stop breaks the 7% rule.** It is -11.4% from 154.7 and still -7.4% from 148. **Flag: not allowed.**
- **Rules-compliant stops** (at most 7% below the fill):
  - Fill at 154.7: stop **143.9 or higher**. That sits just above the 141.67 gap-fill level, so a plain gap fill would stop the trade out. Historically the stop was hit first 42% of the time, and reward to risk is 0.67:1. **Not recommended.**
  - Fill at 148 (gap-fill limit): stop **137.7 or higher** (-6.96%). That sits right on the 12-03 low of 137.53, where stops tend to get swept (inference). Reward to 162 is 1.36:1, but the stop was hit first 63% of the time in this window.
  - Fill at 150: stop **139.5 or higher**.
- **Thesis invalidation:** a daily close below **137.5** (12-03 low and the 20d at about 141). That would mean the reversal off the 122.8/123.7 double low has failed. Below 131.85 (11-30 low) the structure is broken.
- **Dollars on a $250 position** (about 1.62 shares at 154.7): a loss at the 7% stop is about **$17.50**. The 1-day 95% VaR is about $15, and the 1-day expected shortfall about $20. One average bad day uses up most of the stop budget, and a gap through the stop could cost more than 7% (the worst day was -15.6%).

## 5. Verdict
**High risk, and the risk to reward does not fit the account's rules today.** SHOP's realized volatility (60% annualized, 95% VaR -6%) makes a 7% stop roughly a coin flip or worse over 20 sessions: touched 66% of the time in this window. It is a 1.7-1.8 beta name heading into FOMC and CPI on a risk-off tape. Today's +9% gap into the 50d has no confirmed new catalyst, and 3 of 4 earlier gaps of 5% or more filled or came within cents of filling. The balance sheet is not the issue: net cash of $4.7B, positive operating cash flow, no debt line. **Do not chase at 154.7.** If the team still wants exposure, use a limit at 148-150 placed **after FOMC and CPI (Dec 10 close)**, with a rules-compliant stop of **137.7 or higher from a 148 fill (139.5 or higher from 150)**, and accept that the stop will often be tested. Early warning: a close back below 150, or QQQ losing 652, during Dec 8-10.
