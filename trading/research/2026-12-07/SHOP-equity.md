# SHOP equity research, 2026-12-07 (Mon, regular session)

Role: Equity Research. This is research only. No Robinhood or order tool was called.
Sources:
- Tauric `get_security_research` report (`data_session 2026-12-04`, generated 2026-12-07T13:14Z, stance **positive**, a 12-month view)
- Tauric thesis (generated 2026-12-07T08:39Z)
- Tauric `get_security_analyst` (refreshed 2026-12-07T00:55Z)
- Tauric `get_quotes` (14:53-14:54Z on 12-07)
- Tauric 15m bars
- Tauric `list_security_insider_transactions`
- Tauric `list_security_institutional_holders` (13F, Q2 2026, the latest complete quarter)
- Tauric news, searchable through 2026-12-07T14:35Z

Technical levels come from 02-sweep.md. "(computed)" marks a change or ratio I worked out. "(inference)" marks a judgement beyond the evidence. **Tauric's report and thesis are Tauric's opinion, not data.**

## Why is SHOP up ~9% today? The catalyst is not confirmed

- **There is no SHOP-specific news dated 12-07 in Tauric** as of 14:35Z. I checked `list_news` by instrument and by entity, three semantic searches, and the CNBC premarket movers list (12-07 12:38Z, art_2vqC), which does not include SHOP. Monday's analyst-calls roundup (CNBC 12-07 13:02Z, art_2vqG) does not mention SHOP either. There are no Form 4 filings (see below).
- The only new SHOP-specific item since Friday's close is the **full BFCM recap released over the weekend** (smallbiztrends, published 2026-12-06 17:50Z, art_2uXH; everything-pr 12-06, art_2uOe):
  - $18.1B in global sales, +24% y/y.
  - 94M shoppers.
  - AI-driven storefront traffic 5.8x, and AI-channel orders 6.6x.
  - Shop Pay was 46% of orders, +44%.
  - Cross-border was 17%.
  - Compare the Black Friday-only figure: $7.6B, +21%, which is about 4.8% of Q4 GMV consensus. It was read negatively and the stock fell 3.9% to 136.24 on 11-30 (aol, art_2mKp; Deutsche Bank's Shah via art_2mVx).
- Market context: the move is **idiosyncratic**. These are 12-07 changes at 14:54Z (computed from Tauric quotes):

  | Ticker | Change |
  |---|---:|
  | IGV (software ETF) | -0.07% |
  | QQQ | -1.46% |
  | XLK | -2.29% |
  | META | +3.0% |
  | CRM | +3.0% |
  | WIX | +2.9% |
  | TOST | +2.2% |
  | MANH | +1.7% |
  | AMZN | +0.6% |
  | MELI | +0.4% |

- Tape: SHOP gapped to open at 149.00 (+5.2% vs the 141.67 close) and extended to 155.10. By 14:53Z it had traded 2.59M shares, about **29% of its 8.97M average daily volume in the first ~24 minutes** (computed). The 15m bars run 14:30 O149.00 H153.60 C153.43, then 14:45 H155.02 C153.07.
- **(Inference)** The most likely driver is a re-rating on the full BFCM number. The +24% for the whole weekend beat the +21% Black Friday print that sold the stock off, and the AI-channel data fits the "agentic commerce" narrative. Morgan Stanley's vertical-software call adds to it (Overweight, $192 target, aol 2026-12-01, art_2nG9; aol 12-03, art_2qEi). Short-covering after the 11-30 drop may be amplifying the move. **This is unconfirmed.** A catalyst not yet in Tauric's feed, such as an analyst upgrade or a partnership, cannot be ruled out. Check again before acting.

## Evidence

### Fundamentals (SEC filings via Tauric report; fiscal labels as filed, FY = calendar)
| Metric | Q3 2026 (qtr ending 2026-09-30) | Q3 2025 | Change (Tauric computed) |
|---|---:|---:|---:|
| Revenue | 3.74B | 2.84B | +31.6% |
| Gross profit | 1.78B | 1.39B | +28.0% |
| Operating income | 568M | 343M | +65.6% |
| Net income | 462M | 264M | +75.0% |
| Diluted EPS | 0.36 | 0.20 | +80.0% |
| Operating cash flow | 818M | 513M | +59.5% |

- TTM to 2026-09-30: revenue 14.2B, operating income 2.1B, net income 2.1B, FCF 2.66B (OCF 2.68B less capex 21M; computed by Tauric).
- Balance sheet at 2026-09-30: cash 1.9B and current marketable securities 2.9B. The current ratio is 4.86 (computed by Tauric). Debt lines are not reported in the served statements, so treat them as unknown, not zero.
- Capital return: 562M of buybacks in Q3, and about $2.5B in 9M 2026, which cut diluted shares by about 2% y/y (news thesis, 2026-11-25). No dividend.
- Q3 GMV was $119B, +29% (art_1Wz0 et al.). GMV and subscription revenue missed guidance by about 1% (thesis risk r1). Q4 guide is low-thirties % revenue growth (thesis catalyst).
- FY2025 net income was 1.23B against 2.02B in FY2024, -39.0%. That is a caveat on earnings quality, and the driver is not in the served data.

### Valuation (computed from the 12-07 price of 154.91, Tauric quote 14:53Z, and Tauric analyst EPS)
- Trailing EPS 1.63 gives about **95x** trailing. Tauric's thesis cites about 87x P/E and about 65x FCF at an earlier price.
- Forward EPS 2.4615 gives about **63x** forward.
- Market cap is $197.7B (Tauric quote). On TTM FCF of 2.66B that is about **74x FCF** (computed).

### Street (Tauric `get_security_analyst`, refreshed 2026-12-07T00:55Z)
- Consensus is **buy**, from 55 ratings: 10 strong buy, 32 buy, 12 hold, 1 sell. 49 analysts give price targets.
- Mean target 176.78 (**+14.1%** vs 154.91, computed), median 180 (+16.2%), high 220, low 120.
- Named targets: Morgan Stanley Overweight $192 (art_2nG9, 12-01), Piper Sandler Overweight $172 (11-24, art_2n8D).

### Ownership
- **Insider transactions: none on file.** Tauric returns zero Form 4 rows for 2025-12-06 onward, with coverage marked complete. **(Inference)** This is consistent with Shopify filing as a Canadian foreign private issuer, whose insiders report on SEDI rather than Form 4. It is not evidence of insider inactivity.
- 13F, Q2 2026 (quarter ending 2026-06-30, filed August 2026), largest single lines:
  - Capital International Investors 54.9M sh
  - FMR 38.2M (47.2M across all lines)
  - Vanguard Capital Mgmt 34.1M
  - Capital World Investors 34.1M
  - Invesco 32.6M (36.6M across all lines)
  - Baillie Gifford 16.4M (28.4M across all lines)
  - Norges Bank 16.4M
- New Q3 holder: Coatue opened a position of 7.80M shares, $1.16B at 9-30 (thesis d4, art_2b78, 2026-11-19). Q3 13F coverage is not yet marked complete in Tauric.

### Technicals (02-sweep.md, through the 12-04 close; 12-07 from quotes)
- 12-04 close 141.67: above the 20d (141.01) and 200d (131.49), below the 50d (153.68). RSI 47.6. MACD had just crossed up.
- Today it is **at the 50d (153.68) and the 11-04 high (153.72)**, with a day high of 155.10.
- Above that: 162.1 (10-30 high), 165-168 (10-22 to 10-29 closes, cloud top 165.13), and the 52w high of 180.88.
- Support: the gap zone 141.7-148.5 (12-04 close to the 12-07 low), 137.53 (12-03 low), 131.85 (11-30 low), and the double low at 122.8/123.7.

## View on a 1-4 week long entry

**Do not chase today. A conditional long is acceptable on a pullback or on a confirmed hold above the 50d. Equity Research grade: positive on the business, neutral-to-cautious on entry timing today.**

- For it:
  - Fundamental momentum is real: 31.6% revenue growth, operating leverage, FCF margin of 22% (as reported), and a record BFCM.
  - The Street skews buy, and the mean target is still +14%.
  - Earnings are not until 2027-02-10, so there is no earnings event in the window.
  - Today's volume is heavy (about 29% of ADV in 24 minutes), which says it is institutional size and not drift.
- Against it:
  - The price is sitting exactly on the 50d / 11-04 resistance at about 154.
  - The catalyst is **unconfirmed**.
  - The stock trades at about 63x forward and about 95x trailing in a risk-off, rate-hike week: FOMC 12-09 with +25bp priced, CPI 12-10, shutdown risk 12-12. Long-duration growth multiples are the most rate-sensitive.
- Reward to risk at the current price is poor (computed). A stop at 137.0 is 11.6% below 154.91, and the first target at 162 is only +4.6% above it, about 0.4x.
- Preferred entry:
  - **146-150 on a partial gap fill** (computed from 148 to the 137 stop: -7.4%; to 162: +9.5%; to 166.5: +12.5%; about 1.3-1.7x), or
  - a **daily close above about 155** that holds through FOMC/CPI. Then 153.7 to 154 becomes support, and a tighter stop under 146 is reasonable (inference).
- Targets: 162, then 165-168.

## Invalidation
- **A daily close below 137.0**, which is below the 12-03 low of 137.53 and back under the 20d. That would erase the whole BFCM re-rating and return the stock to its November downtrend.
- Early warning (inference): if today's gap fills completely, with a close below 141.7, the move was a failed breakout. Stand aside even before 137.
- Thesis-level: a negative read-through on Q4 GMV, for example Street GMV estimates cut after BFCM, or an adverse ruling in the consumer-data class action (thesis r2).

## Key risk
**A macro rate shock on a richly valued, high-beta name in the week of FOMC (hike priced) and CPI.** A hawkish surprise, such as 50bp or guidance for more hikes, or a hot CPI, could knock out a gap that sits right at resistance. The secondary risk is that the catalyst is unknown. If the rally is mostly short covering on a weekend recap, follow-through could be weak, and gaps that stop at the 50d often retrace (inference).
