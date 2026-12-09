# XLV equity research, 2026-12-09 (Wed, FOMC day)

Role: Equity Research. Research only, paper mode. No Robinhood or order tool was called.
This updates `2026-12-08/XLV-equity.md` (fund structure, LLY TRIUMPH-5 detail, LLY/UNH Street data, MA backdrop still stand).
Sources (all Tauric, pulled 2026-12-09 ~14:50Z): `get_quotes` (14:50Z, stale=false), `get_security_analyst` JNJ (refreshed 12-09 04:05Z),
`list_news` LLY (from 12-08 12:00Z) and UNH (from 12-08), `search_news` (JNJ investor day; Medicare Advantage / CMS / drug pricing; shutdown).
Weights: LLY ~16.8% (12-08 note, Tauric report); top-5 concentration 44.5% (Tauric XLV report, data_session 12-08).
"(computed)" = my arithmetic. "(inference)" = judgement. Tauric's XLV stance (neutral, 12-08 session) is **Tauric's opinion**.

## Prices (Tauric get_quotes, 12-09 14:50Z)
| Symbol | Last | Prev close 12-08 | Chg | Note |
|---|---:|---:|---:|---|
| XLV | 185.48 | 185.10 | +0.21% | Day range **183.375**-185.73; 52w high 192.32 |
| LLY | 1424.67 | 1424.10 | +0.10% | Faded from 1447 intraday on 12-08 (12-08 note) to close 1424.10; 52w high 1475.25 |
| UNH | 360.64 | 361.58 | -0.26% | |
| JNJ | 266.60 | 267.84 | -0.46% | Low 264.42 |
| ABBV | 291.23 | 290.91 | +0.11% | |
| SPY | 726.38 | 724.36 | +0.28% | |

**(Inference)** XLV dipped to 183.375 in the first minutes — **inside yesterday's 182.5-184.3 entry zone** — and bounced. The defensive bid held
while the tape rotates to cyclicals (Tauric sector rotation risk-on; XLV +0.05% at 14:45Z per 01-market.md).

## Top-holding news since 12-08
**JNJ — investor day 12-08 (new, material):**
- 2027 adj. EPS guide **$10.90-11.10** vs consensus ~$11.42-11.55; 2027 operational sales growth 5-6% vs ~6.2% consensus (6-7% ex 53rd week)
  (financial-news.co.uk 12-09 00:24Z, art_2xIh; bnnbloomberg 12-08, art_2xcB; CNBC 12-08, art_2xmW).
- Guide absorbs ~$1.43/sh dilution from Firefly/Sail/Ollin deals and $0.25 FX (art_2xIh). 2028 EPS ≥ $13.70 vs $13.85 consensus (art_2xcB).
- Offsets: long-term sales CAGR raised to **7-9% through 2032** (from 5-7%), double-digit growth in 2029, FCF ~$30B by 2029, 17 potential $5B+ drugs (art_2xIh, art_2xcB).
- Stock: -4% premarket 12-08, closed ~flat (fool 12-08, art_2xwA); -0.46% today.
- Street (Tauric get_security_analyst, 12-09 04:05Z): buy; 5 SB / 11 B / 5 H / 2 S; mean target 279.94 (**+5.0%** vs 266.60, computed);
  forward EPS still **11.562** — above the new guide midpoint (11.00), so **(inference)** consensus has not yet been cut and ~3-5% downward revisions are likely.
  At guide midpoint JNJ is ~24x 2027 EPS (computed).
- **(Inference)** Net mildly negative near-term for XLV (JNJ is a top holding), largely absorbed already (stock closed flat on the day).

**LLY:** no new fundamental event. TRIUMPH-5 retatrutide coverage continues (wptv 12-08, art_2xtP, 23-article story; newser 12-08, art_2xmN);
BLA early 2027. ABC on gray-market peptides; LLY suing sellers (art_2y4K, 12-09). NVIDIA AI-lab partnership recaps (art_2xSz). Street per 12-08 note:
mean target 1491.92 → **+4.7%** vs 1424.67 (computed; target not re-pulled today).

**UNH / managed care:** no company event. KFF data: UNH has the highest MA prior-auth denial rate (17% vs 12% average) (aol 12-09, art_2y9Z) — reputational/policy
fodder, not new data. Antitrust/RICO class action vs Lyric + Elevance, Aetna, Cigna, HCSC over claims-editing, filed 12-07 (insurancebusinessmag, art_2y4S/art_2xEw) —
**UNH not named**; small XLV weight for ELV/CI/CVS (inference).

**Policy:** year-end bipartisan health package advancing: ~$4B to offset the Medicare physician pay cut and a **ban on PBM spread pricing in Medicaid managed care**;
the $35 commercial insulin cap was left out (medicaldaily 12-09, art_2xOx). **(Inference)** Mildly negative for PBM owners (CVS, CI, UNH/Optum), neutral for pharma.
No new CMS Medicare Advantage action found since 12-03. Funding deadline Fri 12-11 23:59 ET; Kalshi shutdown odds 25.2% (CNBC 12-08, art_2xsg).

## View on a 1-4 week long entry
**Verdict: supportive (conditional on price discipline).** Fundamentals of the largest weight (LLY: Phase 3 win, 2027 EPS consensus rising per 12-08 note)
and the defensive profile into FOMC/CPI/shutdown risk support a long; the new JNJ guide-down is a modest, mostly-absorbed headwind; no sector-level policy shock today.
Valuation (fwd P/E ~22 per Tauric report) and limited upside to LLY/JNJ mean targets (+5%) cap the upside, so entry price matters.
- Entry zone **182.5-184.3** (offered intraday today at 183.375). Above ~185.5, reward/risk to 189.7 vs 179.9 is ~0.8x (computed).
- Targets 189.7 / 192.3. Price invalidation: **daily close below 179.9** (SMA50 / 12-01 low).

**Fundamental invalidation:** a CMS/Congressional action hitting Medicare Advantage rates or drug pricing (e.g. an MFN/IRA-negotiation expansion in the year-end package),
an LLY retatrutide safety or regulatory setback, or broad 2027 estimate cuts spreading beyond JNJ (e.g. ABBV/MRK guide-downs).

**One-line verdict: supportive for a 1-4 week long on a 182.5-184.3 pullback — invalidated by adverse MA/drug-pricing policy, an LLY setback, or a close below 179.9.**
