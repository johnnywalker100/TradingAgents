# XLI equity research, 2026-12-09 (Wed, FOMC day)

Role: Equity Research. Research only, paper mode. No Robinhood or order tool was called. First Equity note on XLI in this cycle.
Sources (all Tauric, pulled 2026-12-09 ~14:50Z): `get_quotes` (14:50Z, stale=false), `get_security_profile` XLI (refreshed 12-09 01:32Z, `complete: false`),
`get_security_analyst` GE (12-09 03:52Z), RTX (12-09 00:59Z), CAT (12-09 03:22Z), `list_news` GE / CAT / RTX / UBER (from 12-05/07),
`search_news` (industrial capex/defense/tariffs; shutdown). Holdings weights are **not served** by the profile (null fields); top-10 = 36.5% (Tauric XLI report, data_session 12-08).
"(computed)" = my arithmetic. "(inference)" = judgement. Tauric's XLI stance (neutral) is **Tauric's opinion**.

## Fund snapshot (Tauric get_security_profile, 12-09)
P/E 26.3, P/B 1.73, NAV 166.94, fund yield 1.13%, 3y beta 0.97, 5y avg return 11.4%. Forward P/E not served.

## Prices (Tauric get_quotes, 12-09 14:50Z)
| Symbol | Last | Prev close | Chg | Note |
|---|---:|---:|---:|---|
| XLI | 168.46 | 166.77 | **+1.01%** | Day 166.29-168.59; above SMA50 167.4, below SMA200 172.35 (02-sweep-etfs.md) |
| GE (GE Aerospace) | 343.34 | 334.71 | **+2.58%** | Evercore initiation (below) |
| RTX | 205.88 | 203.53 (adj.) | +1.15% | |
| CAT | 568.98 | 563.40 | +0.99% | |
| HON | 235.23 | 231.70 | +1.52% | |
| UBER | 61.94 | 62.38 | -0.71% | **At its 52w low (61.46 today)** |
| SPY | 726.38 | 724.36 | +0.28% | XLI outperforming by ~0.7pp (computed) |

## Holding-level fundamentals and Street
- **GE Aerospace:** Evercore ISI **initiated Outperform, $390 PT** (aftermarket visibility/margins) (CNBC analyst calls 12-09 13:47Z, art_2yet).
  Tauric analyst: buy; 3 SB / 16 B / 3 H / 1 SS; mean 376.76 (**+9.7%** vs 343.34), median 380; fwd EPS 9.31 → ~37x (computed).
  TTM revenue $52.6B (+19.5%), NI $9.1B; 2027 Street: sales +12% to $56.8B, NI +12% (fool 12-08, art_2xoo). Delivered 16th F404 for Tejas (art_2wpC).
- **RTX:** Tauric analyst: buy; 6 SB / 10 B / 9 H; mean 227.67 (**+10.6%** vs 205.88); fwd EPS 8.09 → ~25x (computed). Record $340B backlog + raised guide (Tauric XLI report).
  SIPRI: top-100 arms revenues record $766B in 2025 (+7.7%); RTX #2 globally (art_2vaI 12-07, art_2vmH). Pentagon Patriot (up to $58.6B) and THAAD (up to $35B) multi-year contracts
  to rebuild interceptor stocks after Iran-war usage (warontherocks 12-08, art_2wyn).
- **CAT:** Tauric analyst: buy; 2 SB / 15 B / 11 H / 1 S; mean 807.26, low 575 — **inconsistent with the 568.98 price and the 52w high of 1073.46** (likely a
  split not reflected in the target set; inference). I do not use CAT's target upside. News is minor (workforce grant, safety tech standard 2027; art_2xH5, art_2wun).
- **UBER:** MoffettNathanson downgraded to hold (maturing US rideshare, robotaxi competition) (CNBC 12-08, art_2wMf/art_2wGJ); -2.32% on 12-08 and at a 52w low (art_2ya7).
  A drag inside XLI, but low single-digit weight (inference; weight not served).
- Also in the sector: JPMorgan downgraded **GE Vernova** to neutral (overvaluation, peaking power orders) and initiated IR/ITT overweight; upgraded HUBB (CNBC 12-07, art_2vqG).

## Sector backdrop
- **Capex/manufacturing:** November PMI 55.4%, 11th straight month of expansion; 154 new planned industrial projects in Nov, 22 ≥ $100M (Industrial SalesLeads via
  massachusettsnewswire 12-08, art_2wZf; secondary source).
- **Defense/fiscal:** Senate megabill would include the NDAA and ~$45B Pentagon munitions funding; House prefers a clean CR to 3-19; Kalshi shutdown odds 25.2%
  (CNBC 12-08, art_2xsg; fiscaltimes 12-08, art_2wbI). **(Inference)** A shutdown is a short headline risk for defense primes; a megabill passing is a positive.
- **Tariffs:** USTR proposed 15-35% tariffs on 14 economies, up to 40% for China, possibly from Jan 2027; US-China truce expires 1-10; USTR hearing 1-25
  (wwd 12-07, art_2w9S; newstribune 12-07, art_2vtR; asianews 12-07, art_2vfu). Mixed for industrials (input costs vs reshoring capex) — inference.
- **Rates:** Tauric XLI report flags rate sensitivity; a hawkish dot plot today is the main macro risk.

## View on a 1-4 week long entry
**Verdict: supportive (fundamentals/news), technically still unconfirmed.** Today's leadership is backed by real holding-level news (GE initiation, defense
demand, PMI expansion) and Street skew is buy with ~10% to mean targets at GE/RTX. Against: below the 200-day (172.35), P/E 26 is not cheap, UBER/GEV
downgrades, tariff and shutdown headlines, and FOMC/CPI binaries within 24 hours.
- Entry: prefer a **daily close above ~167.4 (SMA50) holding after FOMC/CPI**, or a dip to 165-166 support; room to 172.4-173.0 (+2.4-2.7% from 168.46, computed).
  Risk to a close below 164.9 (below 165 support) is ~-2.1% → ~1.2x (computed). A close above 172.4 opens 176-178 (inference).

**Fundamental invalidation:** a hawkish dot plot/hot CPI pushing the 10Y back above ~5.05% (rate-sensitive cyclicals), a shutdown that stalls the NDAA/munitions
funding, a broad tariff escalation (US-China truce collapse), or a GE/RTX guide-down or downgrade wave. Price invalidation: **daily close below ~164.9**.

**One-line verdict: supportive (moderate) for a 1-4 week long once the SMA50 reclaim holds post-FOMC/CPI — invalidated by a hawkish rates shock, a shutdown/NDAA stall or tariff escalation, or a close below ~164.9.**
