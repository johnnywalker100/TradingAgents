# XLI macro view, 2026-12-09 (Wed, FOMC day)

Role: Macro Strategy. Research only (paper mode). No Robinhood or order tool was called.
Question: is XLI a good 1-4 week long swing entry today, judged on the macro backdrop, and where is it invalidated?
This is the first macro file on XLI. The rates table is in `SHOP-macro.md` section 1 (same date). Every figure carries
its period, the date it became known, and its source. **[inference]** marks my reasoning.

## 1. Today
- XLI 168.46 (+1.01%), range 166.29-168.59; 52w 153.37-188.19 (Tauric `get_quotes` 14:50Z). ITA (aerospace and
  defense) 73.75 (+1.72%), same source. The XLI SMA200 is 172.35 and the SMA50 is ~167.4 (02-sweep-etfs.md).
- Rotation is risk-on with XLB, XLI and XLF leading (`get_equity_sector_rotation` 14:45Z, 01-market.md). AVAV is up
  +24.8% on a raised FY27 outlook (`get_equity_movers` 14:45Z; art_2yem).

## 2. The industrial cycle (dated)
| Indicator | Latest | Prior / trend | Period, known | Source |
|---|---|---|---|---|
| ISM Manufacturing PMI | **55.4** (consensus 55) | about 55.4 in Oct; "near a four-year high" | Nov, published 12-01 | ibtimes 2026-12-03, art_2rBo |
| ISM new orders | **56.9** | above 50 for 11 straight months | Nov | art_2rBo |
| ISM supplier deliveries | 60.2 | 59.1 Oct (slower deliveries = strong demand, plus supply strain) | Nov | art_2rBo; art_2ob8 (12-01) |
| Industrial production | 102.24 (2017=100), **-0.43% m/m** | Sep +0.60%; Mar-Oct +1.07% | Oct, known 2026-11-24 | Tauric `get_series_observations us.industrial_production.index.sa` |
| Durable goods orders | $346.8B, +0.24% m/m | Sep +2.02%; Mar-Oct +8.2% | Oct, known 2026-12-03 | Tauric `us.durable_goods_orders.new.sa` |
| Construction spending | +8% in Oct to $105B, -1.1% y/y | | Oct, reported 12-01 | art_2ob8 |
| Real GDP | Q3 **3.4%** ("fastest in 5+ years") | | Q3, cited 12-03 | art_2rBo |

The Tauric XLI report (12-08) cites "GDP 4.3%". That does not match art_2rBo's 3.4% for Q3. It is unresolved and may
be a different measure or vintage, so the figure is not relied on.

**[inference]** Survey demand (ISM 55+, new orders 56.9, durable orders up 8% since March) is firmly expansionary.
Hard output (IP) dipped in October. The macro cycle is a tailwind for cyclicals. The catch is that a strong ISM with
slow deliveries is part of why the Fed is hiking. Payrolls of -6k in November (art_2wM7) are the soft spot.

## 3. Policy channels
- **Defense (RTX, GE Aerospace, LMT, GD, NOC are major XLI weights).**
  - The administration asked for $1.5T in total defense spending: $1.15T base plus a $350B supplemental. AEI says
    there is "zero" chance Congress approves the base request (fiscaltimes, 12-03/04, art_2sj4).
  - Negotiators discussed $45B for munitions alongside a block on offensive operations against Iran (art_2wbI, 12-08).
  - The House funding package released 12-08 runs to 2027-03-19 at current levels. **Democrats defeated a
    $235B+ defense supplemental** attached to it (aa.com.tr, 12-09 03:15Z, art_2xJn).
  - **[inference]** The big defense upside is deferred to 2027, when Congress will be Democratic. The near term is
    level funding. Order backlogs (RTX $340B, Tauric report) carry the defense names. ITA and AVAV strength today is
    company and earnings driven.
- **Shutdown (12-11).** A CR to 03-19 is the likeliest outcome (art_2xJn, art_2wfX). There is a tail risk:
    Trump and Hegseth threatened troop and Ukraine-aid pullbacks if a shutdown happens (art_2xcI, 12-08).
    **[inference]** A lapse would hit defense contractors' sentiment first. The odds are lower after 12-09's package.
- **Tariffs.**
  - Trump threatened tariffs of up to 300% on companies that do not build US plants (Korea, China, Japan, Mexico,
    Canada; art_2vfu, 12-07).
  - Section 301 proposals have hearings starting 2027-01-25 (art_2vfu). A truce expires 2027-01-10 (12-08 file).
  - Polysilicon and solar import price floors took effect 12-04 (art_2tk6).
  - **[inference]** This cuts both ways for XLI. Reshoring capex helps machinery and electrical equipment. Input
    costs and supplier strain hurt margins. The decisive dates fall just outside or at the edge of a 1-4 week window.

## 4. Rate and Fed sensitivity (Tauric `get_security_history`, adjusted closes)
| Event | XLI | XLV | SPY |
|---|---:|---:|---:|
| FOMC hike 09-16 (day) | -0.08% | +0.07% | -0.44% |
| 09-16 to 09-23 | +1.09% | +1.00% | +2.08% |
| 10-28 / 10-29 (Oct FOMC hold, date inferred) | +0.34% / +0.97% | +0.30% / +2.40% | n/a |
| CPI 10-14 | -0.97% | +2.53% | -1.08% |
| CPI 11-10 | -0.09% | +0.29% | -0.37% |
| 11-09 to 11-17 | -2.45% | -1.64% | -2.69% |
| Tech rout 11-20 | -3.09% | -0.12% | -3.64% |
| 11-25 to 12-03 (10Y 4.85 -> 5.08, ISM 55.4) | **+5.74%** | -0.63% | n/a |
| 12-03 to 12-08 (10Y 5.08 -> ~5.00) | -3.21% | +1.41% | n/a |

**[inference]** XLI behaves like a market-beta cyclical (moves of similar size to SPY on the days above). It reacts mildly to expected hikes, falls with SPY on inflation
scares and risk-off, and rallies when higher yields reflect *growth* (the late-November run on ISM). Its sensitivity
is to growth and risk appetite more than to the level of rates. A hawkish surprise driven by inflation (hot core CPI)
is its worst case. Hawkish dots that come with a strong-growth SEP are much less damaging.

## 5. Reaction map, inference
| Outcome | XLI |
|---|---|
| Hawkish dots, hot core CPI (>= 0.3%), 10Y > 5.10 | -2% to -4% over 1-3 sessions, back to 162-165; the SMA200 reclaim fails |
| Base, or hawkish but with an upbeat SEP growth path | Holds 166-169; attempt on 172.35 (SMA200) |
| Dovish (1 hike or fewer in dots, core <= 0.2%), risk-on | Best of the three ETFs. Through 172.35 toward 173-176 in 1-4 weeks, helped by flows (>$877M creations late Nov, Tauric report) |

## 6. Verdict
- **[inference]** The macro backdrop favours cyclicals: ISM 55.4 with new orders 56.9, Q3 GDP 3.4%, durable orders
  up 8% since March, and risk-on rotation for two sessions. Against it: the overhead SMA200 (172.35, ~2.3% away);
  a defense supplemental deferred to 2027; IP down in October; payrolls negative; and FOMC and CPI binary risk
  within 24 hours. As a 1-4 week swing it has the best macro *direction* of the three if the events pass benignly.
  It is not one to front-run on FOMC day.
- **Invalidation (macro):** a hot core CPI (>= 0.3% m/m) or hawkish dots (median 2027 >= 4.9%) that push the 10Y
  above 5.10% on *inflation*, not growth; a government shutdown after 12-11; a December ISM back below ~52 (due early
  January, edge of the window). Price: a close back below 165.0 (12-08 low 164.95), or a failure at 172.35.

**Verdict: mild tailwind (cyclical backdrop supportive), but entry conditional on FOMC/CPI passing; not before.**
**Invalidates:** a hot core CPI or hawkish dots that lift the 10Y above 5.10% on inflation, or a shutdown after 12-11.
