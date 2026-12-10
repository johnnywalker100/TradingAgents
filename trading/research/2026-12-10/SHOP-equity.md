# SHOP equity research, 2026-12-10 (Thu, post-FOMC hike, CPI day)

Role: Equity Research. Research only, paper mode. No Robinhood or order tool was called.
Updates `2026-12-09/SHOP-equity.md` and `2026-12-09/SHOP-deep-run.md`. Fundamentals there still stand unless changed below.
Live price from the main session: **154.15** (Robinhood, 14:50Z). Tauric report and thesis were already pulled in `02-sweep-stocks.md`, so they were not re-fetched.
"(computed)" means my arithmetic on cited figures. "(inference)" means judgement beyond the evidence. Tauric's stance (**positive**, report generated 12-10 12:41Z) is **Tauric's opinion, not data**.

## Results and estimates
- Q3 2026 (10-Q period): revenue $3.74B (+31.6% y/y), operating income $568M (+65.6%), TTM FCF $2.66B, current ratio 4.86 (Tauric report via 12-09 deep run).
- Q4 guidance: low-30s % revenue growth. BFCM GMV $18.1B (+24%), AI-channel orders up 6.6x (Tauric thesis 12-10; fool 12-09 art_2yem).
- TTM revenue about $14.2B (+32.5%), GAAP net income about $2.1B (fool 12-08, art_2x3X).
- EPS (Tauric `get_security_analyst`, refreshed 12-10 01:02Z): trailing 1.67, forward 2.4659. At 154.15 that is **~92x trailing and ~62.5x forward** (computed).
- Next earnings: 2027-02-10 (Tauric calendar, via sweep). Outside the 1-4 week window.

## Analysts (Tauric `get_security_analyst`, refreshed 12-10 01:02Z)
- Consensus **buy**: 11 strong buy, 32 buy, 12 hold, 1 sell (56 ratings, 50 targets). **Unchanged from 12-09.**
- Targets: mean **176.96**, median 180, high 220, low 120. The mean is **+14.8%** above 154.15 (computed).
- No named SHOP rating or target change since 12-08 in Tauric news (`search_news`, 12-10).

## Insiders and filings
- `list_security_filings` (through 12-04, published 12-10 06:07Z): **nothing new since 12-04.** The latest are Form 144s on 12-04 and 12-01 (x2), an 8-K on 12-01 (items 7.01/9.01) and a Form 4 on 11-13.
- `list_security_insider_transactions`: not re-queried. On 12-08 and 12-09 it returned zero rows despite the Form 4/144 filings, so that dataset is unreliable for SHOP.
- (Inference) The three Form 144s point to planned affiliate selling into strength: a mild supply overhang at 153-157, not a thesis breaker.

## News (Tauric `list_news` instrument=SHOP since 12-09 14:00Z; `search_news` since 12-08)
- Only one new item, a TSX recap: SHOP rose 3.6% on 12-09 to C$222.80, which is the **CAD** price (baystreet 12-09, art_2yQZ). There is no new company event.
- Read-across: **Adobe** fell about 6.5% premarket on a FY27 revenue guide of $27.9-28.1B vs $29.02B consensus (CNBC 12-10, art_2zEa). (Inference) That is a negative for software sentiment today, though Adobe's problem (AI substitution of seat-based creative tools) differs from SHOP's GMV-driven model.
- Macro: Fed hiked to 4.00-4.25% with "two to three more" hikes pencilled for 2027 (aol/Reuters 12-10, art_2zHX). Markets brushed it off and the 10Y is about 4.97%. That backdrop is hostile to SHOP's ~62x forward multiple.
- Still standing from 12-07/12-09: Meta Muse/Shop Pay integration (positive), and AI-agent orders at only 0.02% of revenue (Triple Whale; counter-evidence).

## Price vs plan (levels from 02-sweep-stocks.md)
- 154.15 is barely above the 12-09 close (154.08) and **below the 156.3 trigger** and the 156.2-157.3 ceiling (12-07 and 12-09 highs).
- Stochastic 82 and CCI 161 are stretched (Tauric technicals 12-09).
- CPI came in line and the 10Y is below 5%, so both macro conditions of the trigger are met. Only the price condition (a daily close above 156.3) is outstanding.

## Verdict for a 1-4 week long
**Neutral today. It turns supportive only if the trigger confirms.**

The fundamentals and the Street are supportive: buy skew, +15% to the mean target, record BFCM, no earnings in the window, and Tauric's deep run came back positive and complete on 12-09. There is no new fundamental catalyst today, though, and the price is still under resistance. The deep run itself made the trade conditional on a close above 156.3.

- **Entry:** only on a daily close above 156.3 today or later (preferably on above-average volume), or on a pullback to 146-149.
- **Invalidation:** a daily close below **143.3** (the deep-run stop, about 1.5x ATR). An earlier warning is a close below 147.0 (the 12-07 swing low).
- **Fundamental invalidation:** target cuts that pull the mean below about 165, evidence that Q4 GMV is tracking below the low-30s % guide, or large executive or founder Form 4 sales.

Tauric requests used for SHOP: 2 (`get_security_analyst`, `list_security_filings`), plus 2 news calls (`list_news`, `search_news`).
