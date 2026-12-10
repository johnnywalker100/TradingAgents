# SHOP - Macro Strategy read, Thu 2026-12-10 (market open)

Role: Macro Strategy (research only). Live reference: SHOP 154.15 (Robinhood 14:50Z, from 02-sweep). Horizon: 1-4 week long swing.
Inferences are marked **[inference]**. Shared backdrop is in 01-market.md and is not repeated here beyond what bears on SHOP.

## Verdict: NEUTRAL, leaning mild HEADWIND (1-4 weeks)
The macro picture does not block a trigger-based entry (close > 156.3 per 02-sweep), but it gives no help. SHOP is the most
rate-sensitive of the three names on valuation, real yields are very high, and tariff/China dates sit inside the window. The demand
side (holiday e-commerce) is the one real tailwind, and it is largely known already. Size small; let price confirm.

## Decisive facts
**Rates (the long-duration channel)**
- 10Y CMT 5.01% (2026-12-08, Tauric `us.treasury.cmt_yield.10y`, 2-day lag); intraday 4.971% +3.4 bp (Tauric `get_cross_asset` 12-10 14:30Z, via 01-market).
- 10Y breakeven 2.11%, 5Y breakeven 2.14% (2026-12-09, Tauric `get_tips_breakevens`). Tauric's real_yield field was null
  (`temporarily_unavailable`). Computed 10Y real yield ~2.90% (5.01 - 2.11; dates one day apart) **[inference]** - a very
  restrictive level for a stock at ~69x trailing FCF (Motley Fool/AOL art_2lT7, 2026-11-29).
- Fed hiked to 4.00-4.25% on 12-09; CME futures price ~70% odds of another 25 bp in January and roughly even odds for March
  (tribune.com.pk art_2zsM, 2026-12-10). Fed raised its long-run neutral estimate to 3.4% from 3.2% (same). Higher-for-longer
  caps multiple expansion **[inference]**.
- MOVE 84.86, -4.4% d/d (Tauric `get_rate_market_indicators`, 12-10 14:32Z; 52w 55.77-115.02): rates vol is easing after FOMC, not stressed.

**How SHOP actually trades vs the 10Y** (our computation from Tauric `get_security_history` daily closes and the 10Y CMT series, 2026-09-30 to 2026-12-08, n=46 days)
- Correlation of daily SHOP returns with daily 10Y changes: **+0.24**; 5-day non-overlapping: +0.47 (n=9, small).
  Beta ~+1.5% per +10 bp. SHOP has **not** traded as a rate-sensitive bond proxy this quarter; it fell hardest on risk-off days
  when yields also fell (11-19 -5.3% and 11-20 -6.3% while the 10Y fell 3 bp then 12 bp). **[inference]** Its near-term
  macro risk is a risk-off/growth scare more than a slow grind higher in yields - but a disorderly yield spike (10Y > 5.15,
  the 11-13 level) would still hit the multiple.
- SHOP +3.9% since 9/30 (148.30 -> 154.08 on 12-09) while the 10Y fell 28 bp (5.29 -> 5.01).

**Consumer and holiday demand (the tailwind)**
- Shopify merchants: BFCM 2026 sales $18.1B, +24% y/y; cross-border 17% of orders; Shop Pay 46% of orders (smallbiztrends art_2uXH, 2026-12-06).
- Adobe: Cyber Week online $48.6B, +9.9%; full Nov-Dec online forecast $275.1B, +6.7% (hngn art_2oFv, 2026-12-02). Mastercard:
  Black Friday e-commerce +13.4% vs in-store +3.8% (pymnts art_2n3y, 2026-11-30). Online share gains continue.
- But the broad consumer is soft: UMich sentiment 51.5 (Nov 2026, released 2026-11-20; Oct 48.0, Sep 48.1) (Tauric `us.consumer_sentiment.umich.nsa`).
  Census retail sales Oct 2026 $748.2B, +0.2% m/m (Sep +0.8%) (Tauric `us.retail_sales.total.sa`, known 2026-11-17; computed).
  CNBC/NRF Retail Monitor Nov +0.2% m/m, weakest since Jun 2025 (01-market, art_2zE7, 12-10). Discounting, not price, drove
  holiday volume (netscape/AP art_2ngb, 2026-12-01).
- Black Friday haul = ~4.8% of Q4 GMV estimate vs 5% a year earlier (Deutsche Bank via AOL art_2n8D, 2026-11-30): strong but
  already in the numbers **[inference]**.

**Trade/tariffs and the dollar**
- USTR proposed Section 301 tariffs on 14 economies (Vietnam up to 35%, Malaysia/Thailand/Indonesia/Cambodia up to 18%,
  Singapore up to 20%) (Business Times art_2noO, 2026-12-01). USTR hearing 2027-01-25 (asianews art_2vfu, 2026-12-07).
- US-China truce expires 2027-01-10; US keeps 20% on top of 25% and could go to 40% if talks fail; Xi-Trump meet in Miami
  around the G20 (newstribune art_2vtR, 2026-12-07; FMT art_2zJE, 2026-12-10). Shopify merchants source heavily from Asia;
  higher landed costs pressure merchant margins and GMV **[inference]**.
- DXY 105.28 at its 52w high (01-market). US merchants are ~63% of revenue (AOL art_2lT7); the rest is translated at a strong
  dollar - a mild headwind **[inference]**.

## Macro invalidation triggers (exit/abort a long, or do not enter)
1. 10Y closes > 5.15% (11-13 level) or the 5Y > 5.00% - a rate shock on a ~69x FCF stock.
2. Fed path re-prices hawkishly: January hike odds near certainty and March > 70% (from ~70%/~50% on 12-10), e.g. on Nov PCE (~12-23).
3. Risk-off day pattern: VIX close > 25 (22.05 on 12-10) with QQQ breaking its recent lows - SHOP's real downside channel this quarter.
4. Xi-Trump summit fails / truce not extended, or tariffs on China move toward 40%, or Section 301 rates finalised at the top of the ranges.
5. Census Nov retail sales (mid-December; date not confirmed in Tauric data) negative, or nonstore retail decelerating.
6. Shutdown beyond a few days (deadline Fri 12-11 23:59 ET; Senate procedural vote failed 45-50, latintimes art_2zmh, 2026-12-10) -
   it would also delay data releases **[inference]**.

## Calendar inside the window
12-11 shutdown deadline; Xi-Trump Miami meeting (described as "next week" on 12-08, tribune.com.pk art_2wUb); 12-18 quad witching;
~12-23 Nov PCE; 2027-01-10 truce expiry; SHOP earnings 2027-02-10 (outside).
