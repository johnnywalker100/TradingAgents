# SHOP equity research, 2026-12-09 (Wed, FOMC day)

Role: Equity Research. Research only, paper mode. No Robinhood or order tool was called.
This updates `2026-12-08/SHOP-equity.md`; the fundamentals, street detail and entry framework there still stand unless changed below.
Sources (all Tauric, pulled 2026-12-09 ~14:50Z): `get_quotes` (price_time 14:50:53Z, stale=false), `get_security_analyst` (refreshed 12-09 01:02Z),
`list_news` instrument=SHOP from 12-07 (feed through 12-09 14:16Z), `search_news` (analyst actions since 12-07), `list_security_filings`
(through 12-04, published 12-09 05:56Z), `list_security_insider_transactions` (from 2025-12-08, coverage complete).
"(computed)" = my arithmetic on cited figures. "(inference)" = judgement beyond the evidence. Tauric's report and thesis
(stance positive; report data_session 12-07, one session stale) are **Tauric's opinion, not data**.

## Price now (Tauric get_quotes, 12-09 14:50Z)
- Last **153.74**, +1.92% vs the 12-08 close of 150.85. Open 150.195, high 154.65, low 150.19.
- Volume 723.7k vs avg 8.86M = **~8% of ADV** in the first 20 minutes (computed) — light, no sign of a volume breakout.
- 52w range 94.00-180.88. Market cap $198.1B (stated).
- Peers: IGV 102.27 (-0.37%), SPY 726.38 (+0.28%). **(Inference)** Today SHOP outperforms software rather than riding it, unlike 12-08.
- Position vs levels (from 02-sweep-stocks.md): pressing the SMA50 153.91 and upper Bollinger 154.86; the 12-07 rejection high 156.24 has **not** been taken out.

## What changed since 12-08
1. **Street (Tauric get_security_analyst, refreshed 12-09 01:02Z):** consensus **buy**; strong buy **11 (was 10)**, buy 32, hold 12, sell 1 (56 ratings, 50 targets).
   Mean target **176.96** (was 176.78), median 180, high 220, low 120. Mean is **+15.1%** vs 153.74 (computed).
   Forward EPS 2.4659 (was 2.4615) → **~62x forward**; trailing EPS 1.63 → ~94x trailing (computed).
   Market cap / TTM FCF 2.66B (Tauric report, TTM to 2026-09-30) ≈ **74x** (computed). One added strong-buy; no named rating/target change found in Tauric news since 12-07 (search_news on analyst actions returned none for SHOP).
2. **News since 12-07 (Tauric list_news):** no new company event. Items are recaps:
   BFCM $18.1B +24%, AI-channel orders 6.6x (fool 12-09 12:31Z, art_2yem); DoorDash-vs-Shopify comparison, TTM revenue ~$14.2B (+32.5%) and
   GAAP NI ~$2.1B (fool 12-08 17:22Z, art_2xbg). The 12-07 catalysts (Meta Muse EU launch with Shop Pay, art_2vDH/art_2vIh) and the counter-evidence
   (AI agents 0.02% of revenue on Triple Whale stores, art_2w5O 12-07) are unchanged. Adobe: US Cyber Monday online +9.5% (art_2vVq 12-07) → SHOP's +24% ≈ 2.4x industry (computed, as yesterday).
3. **Filings (Tauric list_security_filings):** nothing new since 12-04. Latest: Form 144 on 12-04 (0001594805-26-000078) and two on 12-01;
   8-K 12-01 (items 7.01/9.01); Form 4 11-13; S-3ASR and 10-Q on 11-03. Next earnings 2027-02-10 (Tauric calendar via sweep) — outside the window.
4. **Insiders (Tauric list_security_insider_transactions, from 2025-12-08, "complete"):** **zero rows**, while the filing list shows a Form 4 (11-13)
   and three Form 144s. Same data conflict as yesterday; treat the transactions set as unreliable for SHOP. **(Inference)** The 144s signal planned
   affiliate selling into strength — a mild supply overhang at 153-156, not a thesis breaker.

## Fundamentals in one line (unchanged; Tauric report, Q3 2026 10-Q period)
Q3 revenue $3.74B (+31.6% y/y), operating income $568M (+65.6%), TTM FCF $2.66B, current ratio 4.86, Q4 guide low-30s % growth. Growth and cash
conversion are excellent; the issue is price: ~62x forward EPS in a week when the 10Y is ~5% and the Fed is hiking.

## View on a 1-4 week long entry

**Verdict: neutral-to-supportive on fundamentals/news, but no entry today at ~154.** The fundamental and Street backdrop supports owning SHOP
on a 1-4 week view (buy skew firming, +15% to mean target, record BFCM, no earnings in window), yet nothing new fundamentally justifies paying up
into the 154-156 resistance on FOMC day with ~8% of ADV traded. Keep yesterday's plan:
- Entry A (pullback): **146-149**. Entry B (breakout): a daily close **above ~156.3 on above-average volume, after CPI (12-10)**.
- Reward/risk at 153.74 vs a 140.5 stop: -8.6% risk vs +5.4% to 162 = **~0.6x** (computed). Not acceptable.
- From 148: -5.1% vs +9.5% to 162 ≈ 1.9x (computed, as 12-08).

**Fundamental invalidation:** an analyst downgrade wave or target cuts that pull the mean below ~165; news that BFCM/Q4 GMV is tracking below the
low-30s revenue guide; new Form 4s showing large executive/founder sales beyond the 144 notices; or a hawkish FOMC/hot CPI that re-rates long-duration
software (IGV breaking down). Price invalidation: **daily close below 140.5** (SMA20 / 12-04 close).

**One-line verdict: neutral (fundamentals supportive, entry not) for a 1-4 week long today — invalidated by Street target cuts/GMV slowdown evidence or a close below 140.5; upgrade to supportive only on a volume close above 156.3 after CPI or a pullback to 146-149.**
