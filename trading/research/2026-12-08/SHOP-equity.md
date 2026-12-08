# SHOP equity research, 2026-12-08 (Tue, regular session)

Role: Equity Research. Research only, paper mode. No Robinhood or order tool was called.
This updates `2026-12-07/SHOP-equity.md` (fundamentals, ownership and the 13F table there still stand and are not repeated).
Sources (all Tauric, 12-08): `get_quotes` (14:50Z), `get_security_analyst` (refreshed 12-08 01:03Z), `list_news` / `search_news` (feed through 12-08 14:08Z, latest listed 14:30Z), `list_security_filings` (through 12-04, published 12-08 05:16Z), `list_security_insider_transactions` (coverage from 2025-12-07, complete). Technical levels from `02-sweep-stocks.md`.
"(computed)" = my arithmetic on the cited figures. "(inference)" = judgement beyond the evidence. **Tauric's report/thesis are Tauric's opinion, not data.**

## What changed since yesterday

1. **Yesterday's catalyst is now identified.** It was **Meta launching its Muse AI agent in the EU**, which has Shop Pay checkout integrated from the September Meta-Shopify partnership (ibtimes 12-07 15:30Z, art_2vDH; ibtimes 12-07 16:31Z, art_2vIh). The full BFCM recap ($18.1B, +24%) was the supporting factor. Yesterday's note flagged the catalyst as unconfirmed; that is resolved.
2. **The gap faded hard.** 12-07: high 156.24, close 147.02. That is -5.9% off the high (computed) and +3.8% vs the 12-04 close of 141.67 (computed). The close was below the 146-150 entry zone's top and well below the 50d (153.8). **(Inference)** Sellers defended the 50d / 11-04 high area exactly where yesterday's note put resistance.
3. **Counter-evidence on the AI narrative.** AI agents placed about 1 in 6,150 orders on Triple Whale-tracked Shopify stores, 0.02% of revenue. AI-referred visitors were 0.27-0.94% of orders. Meta Muse was 78% of agent requests, helped by a $25 cash-back promo (searchenginejournal 12-07 18:00Z, art_2w5O). **(Inference)** The "agentic commerce" story is a narrative and option value, not a near-term revenue driver.
4. **Industry context.** Adobe: US Cyber Monday online spend $15.6B (+9.5%). Thanksgiving-to-Cyber Monday $48.6B (+9.9%). Shopify's +24% is about 2.4x the industry rate (computed), i.e. share gains (rttnews 12-07 20:00Z, art_2vVq).
5. **Today (12-08 14:50Z, Tauric quote).** Last 151.54, +3.07% vs 147.02. Open 147.68, low 146.20, high 151.93. Volume 547k, about 6% of the 8.98M ADV (computed), much lighter than yesterday's open. It trades near the top of the day range (93% of it, computed). Software is broadly bid: IGV +3.97%, QQQ +1.20%, AMZN +2.41%, SPY +0.62%. **(Inference)** Today's move is mostly beta to the software/tech rebound, not new SHOP news. There is **no SHOP-tagged article dated 12-08** in Tauric (`list_news` from 12-08 00:00Z returned empty), and SHOP is not in the title of CNBC's 12-08 analyst-calls roundup (art_2wKA; body not annotated, so I cannot fully rule out a mention).

## Street (Tauric `get_security_analyst`, refreshed 2026-12-08 01:03Z; unchanged from 12-07)
- Consensus **buy**: 10 strong buy, 32 buy, 12 hold, 1 sell (55 ratings). 49 targets.
- Mean target 176.78 (**+16.7%** vs 151.54, computed). Median 180 (+18.8%). High 220, low 120.
- Trailing EPS 1.63 and forward EPS 2.4615 give **~93x trailing and ~62x forward** at 151.54 (computed). Market cap $194.8B (quote) is ~73x the TTM FCF of 2.66B (computed; FCF from yesterday's note, Tauric report).
- No new rating or target change found since Morgan Stanley OW $192 (12-01) and Piper OW $172 (11-24).

## Filings and insiders
- Latest filings (`list_security_filings`): **Form 144s on 12-01 (two) and 12-04**, an 8-K on 12-01 (items 7.01/9.01, Reg FD exhibit; **(inference)** most likely the BFCM release), a Form 4 on 11-13, and the 10-Q / 8-K earnings release on 11-03. A Form 144 is notice of a *proposed* sale of restricted or control stock. The filer names and sizes are not in the served data.
- **Data conflict.** `list_security_insider_transactions` returns zero rows from 2025-12-07 (coverage "complete"), yet the filing list shows a Form 4 accepted 11-13. Treat the transactions dataset as unreliable for SHOP, not as proof of no activity. **(Inference)** Three Form 144s within a week around a 9% rally suggest planned insider or affiliate selling, a mild supply overhang. They are not a strong signal on their own: Shopify insiders sell routinely under plans.
- Next earnings: 2027-02-10, outside the 1-4 week window.

## View on a 1-4 week long entry

**Verdict: conditional. Do not buy at 151.5. Buy only on a pullback into 146-149, or after a daily close above ~156 that holds through FOMC (12-09) and CPI (12-10).**

- For:
  - The catalyst is now known and real: Meta distribution plus Shop Pay.
  - BFCM growth is ~2.4x the industry.
  - The Street skews buy with +17% to the mean target.
  - No earnings in the window.
  - Today's low of 146.2 held above the 12-07 open gap area. Software is rebounding today.
- Against:
  - At 151.5 the price is back under the 152.5-156.2 resistance that rejected it yesterday by 5.9%.
  - Today's volume is light.
  - The multiple (~62x forward) is the most rate-sensitive kind in a hike week.
  - Insider Form 144s.
  - The AI-agent revenue is 0.02% of orders.
- Entry zone: **146-149**. That is yesterday's close and today's low/open, just above the SMA20 / 12-03-04 support at 140.9-141.7.
- **Invalidation: a daily close below 140.5**, below the SMA20 (140.9) and the 12-04 close (141.67). That would mean the 12-07 gap has fully failed. The catastrophic stop is 137 (below the 12-03 low of 137.53), as in yesterday's plan.
- Reward to risk from a 148 entry (computed):
  - Against a 140.5 stop: -5.1%. Against 162: +9.5%, about **1.9x**. Against 166.5: +12.5%, about **2.5x**.
  - Against the 137 stop: about 1.3x and about 1.7x.
- At 151.5 against a 140.5 stop: -7.3% risk for +6.9% to 162, under 1x (computed). That is not acceptable.
- Targets: **156.2** (12-07 high; first scale), **162** (10-30 high), **165-168** (late-October closes / cloud top).

## Key risk
A hawkish FOMC or hot CPI that hits long-duration software multiples. Second: yesterday's rejection at the 50d says supply sits at 153-156 (including possible Form 144 sellers). A second failure there would likely send it back to the 141 support (inference).
