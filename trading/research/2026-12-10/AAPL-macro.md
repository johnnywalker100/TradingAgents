# AAPL - Macro Strategy read, Thu 2026-12-10 (market open)

Role: Macro Strategy (research only). Live reference: AAPL 350.94, -0.4% (Robinhood 14:50Z, from 02-sweep). Horizon: 1-4 week long swing.
Inferences are marked **[inference]**. Shared backdrop: 01-market.md.

## Verdict: NEUTRAL, mild TAILWIND from its defensive profile (1-4 weeks)
AAPL is the name least exposed to rates and has the lowest volatility of the three. In a hawkish, narrow, VIX-22 tape it behaves as
quality ballast. Holiday electronics demand is strong. The headwinds are cost and policy: memory-chip inflation squeezing margins, a
strong dollar, and China tariff risk around the Xi-Trump meeting and the 2027-01-10 truce expiry (at the far edge of a 4-week window).
Macro supports a breakout entry (close > 358.54 per 02-sweep) more than a mid-range buy; upside in 4 weeks is modest for a 38x stock.

## Decisive facts
**How AAPL trades vs the 10Y** (our computation, Tauric `get_security_history` + `us.treasury.cmt_yield.10y`, 2026-09-30 to 2026-12-08, n=46)
- Daily correlation with 10Y changes: **-0.01** (beta ~0); 5-day: +0.54 (n=9, small). Daily volatility ~1.35% (vs SHOP 3.6%, AVGO 4.3%).
- On 11-20 (10Y -12 bp, risk-off) AAPL fell only 1.9% vs AVGO -12.2% and SHOP -6.3%. AAPL +5.9% since 9/30 (332.77 -> 352.27).
  **[inference]** The rate path is not a first-order driver for AAPL this quarter.

**Rates**
- 10Y 5.01% (12-08, Tauric CMT); 10Y breakeven 2.11% (12-09, Tauric `get_tips_breakevens`) -> real ~2.9% **[inference]**.
  CME ~70% January hike (art_2zsM, 12-10). AAPL trades ~38x trailing earnings (ibtimes art_2yoI, 2026-12-09) - rich, but the
  market has treated it as a quality haven rather than a duration asset **[inference]**.

**Consumer / holiday demand**
- Electronics led Cyber Monday: $4.2B, +13.5% (Adobe via hngn art_2oFv, 2026-12-02); Mastercard: Black Friday electronics and
  software +7.9% (CNBC art_2o12, 2026-12-01). The iPhone Duo was among the top sellers (art_2ngb, 2026-12-01).
- Apple guided a record December-quarter revenue on early demand for the foldable iPhone, with limited supply (art_2yoI, 12-09).
- Broad consumer is soft: UMich 51.5 in Nov (Tauric `us.consumer_sentiment.umich.nsa`, released 11-20); Census retail sales Oct
  +0.2% m/m (Tauric `us.retail_sales.total.sa`, known 11-17; computed); NRF Nov +0.2% m/m (01-market). Premium buyers have held up
  better **[inference]**.

**Costs, supply and policy**
- Memory costs: Apple guided a December-quarter gross margin of 45-46% vs 47.9% a year earlier; it is reportedly near a long-term memory deal
  with Samsung (art_2yoI). Apple raised prices by $100 across lines (KATV art_2oEP, 2026-12-01) and reportedly cut its 2027
  shipment goal 5.6% to 220M (webindia art_2ntT, 2026-12-01); iPhone 18 mass production was reportedly pushed to January 2027 on memory
  costs (rttnews art_2tmn, 2026-12-04). These are reports, not company statements.
- US-China: truce expires 2027-01-10; the US keeps 20% on top of 25% on China, with a threat of 40% if talks fail (art_2vtR, 12-07);
  Xi-Trump in Miami around the G20 (art_2zJE, 12-10). Section 301 proposals on 14 economies include Vietnam up to 35% and other SE Asian
  assembly hubs at up to 18% (art_2noO, 12-01). Apple's assembly runs through China, India and Vietnam **[inference, general knowledge]**.
- The NDAA Chip Security Act language may be broad enough to reach consumer-electronics chips (art_2z3i, 12-09) - a tail risk.
- DXY 105.28, at its 52-week high (01-market): a translation headwind on international revenue **[inference]**.

## Macro invalidation triggers
1. Xi-Trump meeting fails or China tariffs move toward 40% / electronics exemptions are removed; any Chinese retaliation that names Apple.
2. Section 301 rates on Vietnam/India-adjacent hubs finalised at the top of the range (USTR hearing 2027-01-25, art_2vfu).
3. DXY breaks clearly above its 52w high (105.31) and keeps rising - pressure on FX-translated earnings.
4. Breadth breaks down into a broad de-risking: SPY closes below its recent low with VIX > 25. AAPL's defensiveness would cut losses,
   not prevent them.
5. Further memory-price escalation, or reports of iPhone price cuts or demand weakness in China.

## Calendar inside the window
12-11 shutdown deadline; Xi-Trump meeting (~week of 12-14); 12-18 quad witching; ~12-23 Nov PCE; 2027-01-10 truce expiry (day ~31 of
the window). AAPL earnings 2027-01-28 (outside).
