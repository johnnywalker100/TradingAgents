# XLV risk analysis, 2026-12-09 (Wed, FOMC day)

Research only (paper mode). No Robinhood tool was called; no order placed, changed or cancelled.
Question: is XLV a good 1-4 week long swing entry today, and where is it invalidated? Answered from the risk side.
Updates `2026-12-08/XLV-risk.md`.

**Sources**
- Daily bars: Tauric `get_security_history` (split_dividend_adjusted, `stale:false`) via Quant's `raw/bars-XLV.json`
  (2025-12-09..2026-12-08) + 2025-12-08 bar from `raw/bars-XLV-prior.json`; SPY `raw/bars-SPY.json`.
  Window **2025-12-08..2026-12-08**, 252 bars / 251 returns; 12-08 bar `unsettled`, `session_complete:true`.
- Intraday reference: 185.18 at 14:45Z (`02-sweep-etfs.md`, Robinhood quote); 12-08 close 185.10.
- Tauric report (data_session 12-08, neutral) and thesis rv_810fd9fa51fa7660 (`raw/XLV-tauric-*.md`).
- News: Tauric `search_news` (Medicare Advantage / CMS / UNH since 12-04; drug pricing / MFN / pharma since 12-03),
  pulled ~14:52Z 12-09. Articles cited by id.
- FOMC/CPI dates: standard 2026 calendar as I know it, **not verified in Tauric** (list in `SHOP-risk.md`). Indicative.
- Computation: `python3 -I` (`risk.py`, `sim.py`, session scratchpad `risk/`).

## 1. Price risk

| Measure | Value | Note |
|---|---:|---|
| 1-day 95% VaR (historical) | **-1.43%** | Parametric -1.70%; 99% VaR -2.12% |
| 1-day 95% ES | **-1.92%** | |
| Worst / best day | -2.52% (09-08) / +3.51% (08-19) | |
| Vol, annualized 20d / 60d / 1y | **20.1% / 19.2% / 17.3%** | Short-term vol ~16% above the 1y level |
| Beta vs SPY 1y / 60d | 0.26 (corr 0.23) / 0.30 (corr 0.32) | Sector/policy-driven, not index-driven |
| Worst 5-day / 5th pct | **-6.1% (from 11-13, CMS selloff)** / -3.0% | |
| Worst 20-day / 5th pct / median | -10.2% (from 02-27) / -4.7% / +1.5% | Window drifted up ~+24%: base rates have a bullish bias |
| Max drawdown | -10.5%, 158.24 (02-27) -> 141.67 (04-29) | Recovered 06-26 |
| Current vs 1y closing high | -2.4% (189.66, 11-04) | Little overhead room |
| Largest down opening gaps | -2.0% (11-06), -1.8% (09-08), -1.8% (07-30), -1.5% (01-27) | Gap 5th pct -0.98%; **zero gaps <= -2%** |
| Touch within 20 sessions | -3%: 35%, -5%: 10%, **-7%: 4%**, -10%: 0% | |

**Event days (indicative).** FOMC days mean -0.69%, worst -1.67% (03-18), 5 of 7 negative (XLV fell on FOMC days even
with beta 0.26). CPI days mean +0.04%, worst -1.93% (07-14), stdev 1.33%. Neither event has produced a tail move.

**Stop simulation** (20 sessions, stop fill = min(open, stop), stop wins ties, n=232):

| Scenario | Stop first | Target first | Neither | Worst fill | EV |
|---|---:|---:|---:|---:|---:|
| -7% / +3% (~190.6, 52w-high zone) | **4%** | 65% | 31% | -7.17% | +1.18% |
| -7% / +5% | 4% | 38% | 58% | -7.17% | +1.51% |
| -3% (~179.6, SMA50 tech stop) / +3% | 32% | 59% | 8% | -4.42% | +0.83% |
EVs are inflated by the window's +24% drift (inference).

## 2. Policy and event risk (the dominant channel)
- **Managed care / Medicare Advantage.** Only 37% of MA contracts got 4+ stars for 2027 (from 44%); >=18 insurers sued
  ($4.3B at stake); UNH exiting 140 counties; DOJ broker-kickback allegations against Aetna, Elevance, Humana
  (art_2tkc, prnewswire 12-04). KFF: UNH has the highest MA prior-auth denial rate, 17% (art_2y9Z, 12-09). New class
  action (12-07) alleges a Lyric/claims-editing price-fixing cartel naming Elevance, Aetna, Cigna, HCSC (art_2xEw, 12-08).
  The CMS CRUSH rule (proposed 11-16) and the "Break Up Big Medicine Act" are named as key risks in Tauric's report.
  This channel produced the window's worst 5-day stretch (-6.1%, 11-13..11-20).
- **Drug pricing / MFN.** CMS announced the third round of Medicare negotiated prices on 11-23 (13 drugs incl. first
  Part B, ~45% net savings, effective 2028) (art_2rSf, 12-03). Incoming Democratic Congress: progressive oversight list
  names LLY and JNJ over "Trump Rx" deals (art_2taV, 12-04). Treasury's proposed China-biotech investment curbs, final
  rules due by March; Pfizer/JNJ warn of chilled dealmaking (art_2wOh, 12-08). No new MFN executive action found in
  Tauric news 12-03..12-09 (the data do not show one; absence is not proof).
- **Support:** LLY +15% dividend and new $30B buyback (art_2wWq, 12-08); CMS extended Medicare GLP-1 Bridge through 2027
  (art_2uXk); Humana raised FY EPS guide to >= $9.50 (art_2v6H, 12-06); JNJ investor day 12-08.
- **Concentration:** top-5 holdings 44.5% (Tauric report); LLY ~16.8% (12-07 file), so a 6% LLY move ~1% on XLV.
- **Calendar:** FOMC today; CPI Thu; funding deadline Fri 12-11 (health riders possible in any omnibus; inference,
  carried); quad witching ~12-18; **quarterly ex-dividend likely mid/late Dec (~0.4%), unverified** - a mechanical price
  drop that moves a close-based stop by ~0.7 pt; valuation fwd P/E ~22 (Tauric report).

## 3. Top 3 ways the trade loses

| # | Path | Likelihood (1-4 wk) | Size | Early warning |
|---|---|---|---|---|
| 1 | **New CMS / managed-care policy shock** (CRUSH final rule, star-ratings litigation, DOJ action) hitting UNH/ELV/CVS/HUM. | Moderate (inference; steady negative MA news flow, no dated catalyst found) | -3% to -6% over a week (11-13..11-20 precedent -6.1%) | UNH/HUM new lows; XLV close < 180.6 (12-01 low) |
| 2 | **Capped upside / mean reversion at the 189.7-192 52w-high zone** with defensive rotation reversing into cyclicals (Tauric rotation 12-09: XLV a laggard, risk-on). Trade stalls, then fades to SMA50 ~179.7. | Moderate-high for a stall; ~1-in-3 for a -3% fade (sim: 32% stop-first at -3%) | -2% to -3% | Rotation stays risk-on after FOMC/CPI; XLV close < SMA20 ~184.3 |
| 3 | **Drug-pricing / pharma-multiple de-rating** (LLY/JNJ from near highs, new Congress oversight, MFN headline). | Low inside 4 weeks (inference; the new Congress sits in January) | -2% to -4% | LLY, JNJ, MRK, ABBV down together on a policy headline |

Macro (FOMC/CPI) is a secondary risk here: beta 0.26, worst FOMC day -1.67%, no gap <= -2% all year.

## 4. Dollar risk, 1 share
- At 185.18 (14:45Z): 7% stop **172.22**, risk **$12.96/share**; worst simulated fill -7.17% -> **$13.28**.
- Probability of reaching the 7% stop in 20 sessions: ~4% (window base rate). Realistic loss is a technical exit:
  close < 179.9 (SMA50 area) -> about **$5.3-5.6/share** (-2.9% to -3.0%).
- 1-day 95% VaR on 1 share: **-$2.65**; ES -$3.56.
- Note: per share, XLV's 7%-stop dollar risk is the largest of the three because its price is highest, but its chance of
  getting there is by far the smallest.

## 5. Verdict
- **Entered today: ACCEPTABLE risk** (lowest-risk name of the three; FOMC/CPI sensitivity small). The issue is reward,
  not risk: ~1:1 to 190.6 from 185.
- **After CPI: ACCEPTABLE**, and better on a 182-184 pullback limit (stop logic close < 179.9, or 7% rule stop ~170-171).
  Watch the unverified ex-dividend date when setting close-based stops.
