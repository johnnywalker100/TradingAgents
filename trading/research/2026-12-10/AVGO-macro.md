# AVGO - Macro Strategy read, Thu 2026-12-10 (market open)

Role: Macro Strategy (research only). Live reference: AVGO 344.02, +8.7% (Robinhood 14:50Z, from 02-sweep). Horizon: 1-4 week long swing.
Inferences are marked **[inference]**. Shared backdrop: 01-market.md.

## Verdict: NEUTRAL (macro); the stock-specific tailwind dominates, policy event risk is the main macro headwind
The earnings news is the driver. Rates are not the binding constraint for AVGO in practice. The macro risk is policy: chip export
controls in the NDAA package, the US-China truce (2027-01-10) and the Xi-Trump meeting, plus the AI-capex risk-off days that have
hit this stock hardest. Macro does not argue against a long, but it argues against chasing a +8.7% gap into overhead supply on day one
(343-350 cloud, 364, 200d 366 per 02-sweep). Prefer a hold of the gap or a pullback entry.

## Decisive facts
**Fundamental catalyst (context for the macro read)**
- FQ4: adjusted EPS $3.91 vs ~$3.81, revenue $35.44B vs $34.88B; AI semiconductor revenue $22.3B (+245% y/y); FQ1 guide ~$38.7B
  vs $37.2B consensus, including $26B AI; dividend +11% to $0.72; up to $20B buyback through 2027-12-31 (AOL/Reuters art_2yTN;
  investinglive art_2z4L, both 2026-12-09). FY27 AI guide raised to $125B from $115B (01-market, CNBC art_2zEa).
- Customers are US hyperscalers: the Google TPU agreement runs to at least 2031; Anthropic is expected to become the largest compute
  customer in 2027 (art_2yTN). DA Davidson calls AVGO a "cleaner AI play" at ~15x next year's earnings, with less
  regulatory/geopolitical complexity than NVDA (247wallst art_2z9R, 2026-12-09).

**How AVGO trades vs the 10Y** (our computation, Tauric `get_security_history` + `us.treasury.cmt_yield.10y`, 2026-09-30 to 2026-12-08, n=46)
- Daily correlation with 10Y changes: **+0.65**; 5-day: +0.86 (n=9). Beta ~+4.9% per +10 bp.
- This is co-movement on risk days, not a discount-rate effect: on 11-20 the 10Y fell 12 bp and AVGO fell 12.2% (346.65 -> 304.41);
  on 11-05 the 10Y fell 6 bp and AVGO fell 10.4%. **[inference]** Yields and AI stocks are moving together on growth/AI-capex
  sentiment; a falling-yield, risk-off day is AVGO's main macro danger, while a modest yield drift up has coincided with gains.
- AVGO -9.9% since 9/30 (351.19 -> 316.37 on 12-09) before today's gap; daily volatility ~4.3% (computed). Expect wide swings.

**Rates**
- 10Y 5.01% (12-08, Tauric CMT); 10Y breakeven 2.11% (12-09, Tauric) -> real ~2.9% **[inference]**. CME ~70% January hike, ~even March
  (art_2zsM, 12-10). MOVE 84.86, -4.4% (Tauric, 12-10 14:32Z). At ~15x forward (art_2z9R) AVGO is less duration-sensitive than
  SHOP **[inference]**.

**Export controls / NDAA (the AVGO-specific macro risk)**
- The negotiated NDAA text (released 12-08) folds in the AI OVERWATCH Act (15-day notice to Congress; mandatory denial for the most
  powerful chips to China/countries of concern), the MATCH Act (licences to service Chinese fabs; allies get 150 days to match) and
  the Chip Security Act (location tracking for advanced chips). The ban on top AI chips to China would last at least 18 months
  (NY Post art_2z3i, 2026-12-09; Epoch Times art_2zpS, 2026-12-10). Chipmakers worry the language could reach consumer-electronics chips (art_2z3i).
- China's Foreign Ministry objected on 12-09 (art_2zpS). The Senate's megabill that would carry the NDAA failed a procedural
  vote; prospects for the broad package are "dwindling" and the House passed a clean CR without the NDAA (hawaiitribune/AP art_2zGB,
  2026-12-10). **[inference]** The export-control language is more likely delayed than killed; for AVGO the direct hit is smaller than
  for NVDA because its AI revenue is custom XPUs/networking for US hyperscalers, but Chinese retaliation (rare earths, art_2zJE) and the
  MATCH Act's ally friction are sector-wide risks.

**Trade/tariffs**
- US-China truce expires 2027-01-10; the US could raise China tariffs to 40% (art_2vtR, 12-07). Xi-Trump in Miami around the G20
  (art_2zJE, 12-10). Trump threatened up to 300% tariffs on companies that do not build US factories; USTR hearing on proposed
  tariffs 2027-01-25 (asianews art_2vfu, 12-07). AVGO's chips are made mostly in Taiwan (TSMC) **[inference, general knowledge]**.

## Macro invalidation triggers
1. AI risk-off day: SOX/QQQ down > 3% with the 10Y falling > 8 bp (the 11-05 / 11-20 pattern), or VIX close > 25.
2. Export controls finalised in a form that covers custom ASICs/networking, or Commerce action naming AVGO; Chinese retaliation
   (rare-earth export curbs, entity listings of US chip firms).
3. Xi-Trump meeting ends without a truce extension, or tariffs on China move to 40%.
4. Hawkish repricing that hits mega-cap tech broadly: 10Y > 5.15% together with QQQ making new lows below 12-09 levels.
5. Price: a close back below ~316 (the 12-09 pre-gap close) would mean the market has faded the beat (technical, not macro).

## Calendar inside the window
12-11 shutdown deadline (NDAA vehicle); Xi-Trump meeting (~week of 12-14); 12-18 quad witching; 12-21 dividend record date
(art_2z4L) and Anthropic joins the Nasdaq-100 (01-market); ~12-23 Nov PCE; 2027-01-10 truce expiry. Next AVGO earnings ~March 2027.
