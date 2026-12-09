# XLV macro view, 2026-12-09 (Wed, FOMC day)

Role: Macro Strategy. Research only (paper mode). No Robinhood or order tool was called.
Question: is XLV a good 1-4 week long swing entry today, judged on the macro backdrop, and where is it invalidated?
This file updates `2026-12-08/XLV-macro.md`. The rates table is in `SHOP-macro.md` section 1 (same date). Every figure
carries its period, the date it became known, and its source. **[inference]** marks my reasoning.

## 1. Today
| Item | Value | Source |
|---|---|---|
| XLV | 185.48 (+0.21%), range 183.38-185.73; 52w 141.97-192.32 | Tauric `get_quotes` 14:50Z |
| XLI / SPY / QQQ | 168.46 (+1.01%) / 726.38 (+0.28%) / 652.02 (+0.35%) | same |
| Sector rotation | risk-on, spread 1.57 pt; leaders XLB/XLI/XLF; laggards XLV/XLRE/XLP | `get_equity_sector_rotation` 14:45Z (01-market.md) |
| 10Y live / real 10Y | 4.985% / ~2.86% [inference] | `get_quotes`; `get_tips_breakevens` (BE 2.13%, 12-08) |
| MOVE | 91.39 (-2.27%) | `get_rate_market_indicators` 14:32Z |

**[inference]** This is the second risk-on session in a row with XLV at the back of the pack. Its intraday low of
183.38 tagged yesterday's 182-184.5 entry zone and recovered, which is constructive on price. The relative macro
tailwind (a flight to defensives) is not active today.

## 2. Defensive vs cyclical behaviour in this hiking cycle (Tauric `get_security_history`, adjusted closes)
| Event | XLV | XLI | SPY | SHOP |
|---|---:|---:|---:|---:|
| FOMC hike 09-16 (day) | +0.07% | -0.08% | -0.44% | +0.08% |
| 09-16 to 09-23 | +1.00% | +1.09% | +2.08% | +9.53% |
| CPI 10-14 (day) | **+2.53%** | -0.97% | -1.08% | -2.28% |
| CPI 11-10 (day) | +0.29% | -0.09% | -0.37% | -3.58% |
| 11-09 to 11-17 | -1.64% | -2.45% | -2.69% | -6.68% |
| Tech rout 11-20 (day) | -0.12% | -3.09% | -3.64% | -6.25% |
| 10Y up 4.85 -> 5.08 (11-25 to 12-03) | -0.63% | **+5.74%** | n/a | n/a |
| 12-03 to 12-08 (10Y 5.08 -> ~5.00) | +1.41% | -3.21% | n/a | n/a |

The XLV and XLI rows for 10-28 onward come from this run's pulls (`get_security_history` XLV and XLI,
10-26 to 12-08). The 09-16 XLI row comes from this run's pull (09-10 to 10-16). The other rows come from
`2026-12-07/XLV-macro.md` and `SHOP-macro.md`.

**[inference]** XLV is the hedge leg. On every hawkish macro day in this cycle it outperformed SPY. It lagged when
rising yields came with strong growth data (11-25 to 12-03, ISM 55.4), because money went to cyclicals. Its 1-4 week
risk is a growth-plus-risk-on regime, not a hawkish Fed.

## 3. Health-policy backdrop (dated, new since 12-08)
- **Insurer antitrust suit.** A class action filed 2026-12-07 (E.D. Pa.) alleges that Lyric and Elevance, Aetna (CVS),
  Cigna and HCSC ran a claims-editing price-fixing "cartel" worth $20B a year. It seeks treble damages under the
  Sherman Act and RICO (insurancebusinessmag, 12-08/09, art_2xEw, art_2y4S). The allegations are untested.
  **[inference]** This is a negative headline for managed care, but ELV, CI and CVS are mid-size XLV weights, and a
  filed suit takes years. Small effect inside the window.
- **Medicare Advantage scrutiny.** A KFF article re-circulated on denial rates: UNH 17% (highest), ELV 5% (aol.com,
  12-09, art_2y9Z). There is no new CMS action. The CRUSH comment deadline is still 2027-01-19 (12-07 file).
- **Drug pricing.** No new federal action found since 12-08. Still open: Democrats take Congress in January with an
  "affordability" agenda (art_2wbI, 12-08), and an oversight memo names LLY and JNJ (art_2taV, 12-04).
  **[inference]** This is a 2027 risk, not a 1-4 week risk, unless a headline accelerates it.
- **Fiscal.** The House package (12-09, art_2xJn) funds the government through 2027-03-19 at current levels and adds
  funding for veterans' health care. It withholds VA EHR funding pending more information on Oracle's request.
  **[inference]** Neutral for XLV.

## 4. Reaction map, inference
| Outcome | XLV |
|---|---|
| Hawkish dots or Warsh, core CPI >= 0.3% | Outperforms (as on 10-14). Holds 183-185 or rises toward 189.7 even if SPY falls. If the move is disorderly (10Y > 5.15, MOVE > 110), it falls less than the market |
| Base | Range 182-188 |
| Dovish (pause tone, core <= 0.2%, 10Y < 4.90) | Lags as money rotates to XLK, XLY and XLI. Pulls back toward 180.5-182 (SMA50 ~179.9) |

## 5. Verdict
- **[inference]** XLV is the only one of the three whose macro exposure *improves* in the adverse event outcome. It
  is the natural long to hold through FOMC and CPI. Against it: two risk-on sessions, a rich ~22x forward P/E (Tauric
  report 12-08), and a managed-care headline drip. Reward to the 189.66 closing high (11-04) is about 2.3% from
  185.48, so the macro case supports a starter or a dip entry rather than full size.
- **Invalidation (macro):** a clearly dovish combination that sustains risk-on rotation. That means the 10Y below
  4.85%, VIX below 18, and XLV lagging the sector board for 3+ sessions. Or a new CMS, MA-rate or drug-pricing
  executive action. Price: a daily close below 180.56 (12-01 low) or below ~179.9 (SMA50).

**Verdict: neutral to mild tailwind for a 1-4 week long.** It is a relative-defensive hedge into FOMC and CPI with low
rate sensitivity. **Invalidates:** a dovish Fed plus soft core CPI (10Y < 4.85%) that keeps the rotation risk-on, or a
new CMS or drug-pricing action.
