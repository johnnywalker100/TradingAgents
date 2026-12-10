# AAPL, devil's advocate (thesis-review), Thu 2026-12-10

Role: devil's advocate on the research team. Research only (paper mode). No Robinhood tool was called and no order was placed, reviewed, changed or cancelled.
No new data was fetched (0 Tauric requests). Every figure comes from `01-market.md`, `02-sweep.md`, `02-sweep-stocks.md`, `AAPL-equity.md`,
`AAPL-macro.md`, `AAPL-quant.md` and `AAPL-risk.md`. "(inference)" marks my judgement. Skills: thesis-review, scenario-analysis.

## The thesis under review
Long AAPL for 1-4 weeks as the low-beta diversifier. The 20-session range is 345.9-358.5 (closing range 342.6-358.5).
- Entry A: buy near 346-347.5 (range low).
- Entry B: buy on a close above 358.54 (breakout).

Stop 340-343. Targets 358 (A) and 375 (B). Rules: $250 max (about 0.71 share, so a fractional limit order is needed), stop no more than 7% below entry, 20-day max hold.

Arithmetic (computed):
- **A:** 347 entry / 341.5 stop is a 1.6% risk, and 358 is +3.2%, so about 2R. Note that today's low is already 346.90, so this zone is in play now.
- **B:** a 359.5 fill / 341.5 stop is a 5.0% risk, and 375 is +4.3%, so about **0.86R**. The quant's version (stop 345.5) was 1.1R.

## 1. The strongest case against

1. **Breakouts from this range have failed every time recently.** The 8 tight-range breakout events from 2026-09-01 to 11-11 produced **0 targets, 6 stops and 2 flat time-outs** (AAPL-quant section 4). Across all 85 new-20-day-closing-high events, stop-first was 52% vs target-first 32%, *worse* than buying on a random day (45% / 47%). Entry B buys the signal that has the worst record in the stock's own tape.
2. **There is no trend and no catalyst.** ADX is 7.4, the Bollinger width 4.4%, and realized volatility 17%. Nothing scheduled inside the window pushes the stock through 358.5 to 375: earnings are 2027-01-28, outside a hold that ends about 01-08. The most likely outcome (about 50% per the risk file) is a sub-2% move and a 20-day time-out: dead money that occupies one of the few position slots.
3. **Valuation is at a ceiling and the Street is at price.**
   - About 33x forward and 38-40x trailing EPS, for about +5% FY27 EPS growth.
   - The multiple hit 37.3x on 11-27, the highest since 2007, against a 10-year average of about 24x.
   - The mean target, 348.6, is *below* the price (median 360, +2.6%).
   - Tauric is neutral ("hold, not a buy"; 12-month -5% to +10%).

   There is no fundamental reason for a re-rating within 4 weeks.
4. **Insiders sold the top of this range.** The COO sold about $38.8M at 349-356 (11-25/11-27), and a director sold about $31.8M at 352-353 (11-16). **Both sales were outside 10b5-1 plans**, i.e. discretionary, at the very levels a breakout must clear.
5. **The margin story is turning down.**
   - Dec-quarter gross-margin guidance is 45-46%, versus 47.9% a year ago, on "unprecedented" memory pricing.
   - iPhone 18 mass production reportedly slipped to January on memory costs.
   - The 2027 shipment goal was reportedly cut 5.6% to 220M, and $100 price rises were applied across lines.
   - Wearables were -10% y/y (Omdia).
   - DXY is at its 52-week high (a translation headwind).

   (inference) Into the January print, the narrative risk is skewed down, and the market may start to discount it within the hold.
6. **The rotation-funding risk.** On 11-30 AAPL was the funding source for a rotation into AI and chips. Today's tape is exactly that: semis lead on AVGO while defensives lag. Anthropic's Nasdaq-100 add on 12-21 and quad witching on 12-18 (with AAPL a top QQQ weight) are mechanical supply dates inside the window (inference on flows). The "safe haven" bid that made AAPL the best Mag-7 YTD is the bid that leaves on a risk-on day.
7. **Event dates.**
   - Apple's answer to the OpenAI counterclaims is due 12-18.
   - Epic SCOTUS arguments are on 01-11.
   - The US-China truce expires 01-10, on day ~21 of the hold.
   - Section 301 tariffs threaten Vietnam (up to 35%), one of Apple's assembly hubs.

## 2. Pre-mortem: three weeks out, the trade hit its stop. What most likely happened?

**Entry B (breakout).** The close above 358.54 was the ninth failed breakout in a row:
1. it poked toward the 360.8 all-time high on a quiet day;
2. the next week a risk-on rotation into semis, or the 12-18/12-21 index flows, pulled it back into the range;
3. a close under 345.9 ran to the 340.6 range floor and took a 340-343 stop.

Two months of failed breakouts (0 of 8) are the cause, not news.

**Entry A (range low).** Today's low of 346.9 was not the floor:
1. a rotation day plus a weekend-shutdown Monday pushed it through 343.7 (12-03 low);
2. a 340-343 stop sits *inside* the 340.6-343.7 support band, so a routine probe of the 11-20 low (340.56) took it before the bounce.

In other words, the stop was placed where the range's own wick lives. The more frequent failure is not a stop but a **time-out**: 20 days of chop, which ends flat while the slot could have held something better.

## 3. Variant perception: is there an edge?

**What consensus believes**
- Buy-leaning (26 of 44 buy or strong buy), but the targets are at price.
- Tauric is neutral.
- Narratives: "Tech Super Staple" (Evercore), "safety name in a storm" (Wedbush).

**Where the thesis differs.** The thesis is the "defensive quality" consensus, bought for low correlation. That is a portfolio argument, not an edge. There is no variant perception on fundamentals.

**The possible edge.** Technical only. Buying the range low has merit: about 2R, low volatility, a defined floor. A breakout buy has a demonstrably *negative* local record.

**Conceded.**
- AAPL is the lowest-risk name of the three: beta 0.56, 1-day 95% VaR -2.0%, -7% touched in only 23% of 20-session windows, and the worst non-earnings gap -3.8%.
- It is above all three averages with +20pp relative strength over 6-12 months.
- Its correlation to SHOP and AVGO is low (0.13-0.24 over 1y).
- No earnings inside the hold.
- Holiday electronics demand is strong (Cyber Monday electronics +13.5%), and Apple guided a record December quarter.

The bear case here is about **opportunity cost and the breakout trigger**, not about a large loss.

## 4. Thesis-breaking risks

| Risk | Likelihood (1-4 wk) | Early sign |
|---|---|---|
| Range chop / time-out flat | High, about 50% | Another rejection at 356-359; ADX staying below 15 |
| Failed breakout (Entry B) | High given 0 of 8 recent (small sample) | A close back below 354.7 within 2 sessions of the trigger |
| Rotation out of defensives / index-flow supply | Moderate, 25-35% | AAPL lagging QQQ on up days; heavy volume 12-18/12-21 |
| Range-floor break toward 325-338 | Low-moderate | A close below 343.7, then 340.5 |
| China tariff / Section 301 / memory shock | Low inside the window; rises at 01-10 | Xi-Trump fails; tariffs toward 40%; new memory-price reports |
| OpenAI counterclaim / legal | Low for a >5% move | An injunction or a regulator joining on 12-18 |

## 5. Scenarios (20 sessions)

| Case | Drivers | Path | Signs |
|---|---|---|---|
| Bull | Risk-off returns and the haven bid comes back; a clean close above 360.8 holds 2 sessions | 365-375 | Two closes above 360.8; AAPL outperforming on down days |
| Base | Range persists, no catalyst | 346-358, time-out within ±2% | ADX below 10; narrow bands |
| Bear | Rotation plus range break | 338-340 (stop), 325 tail | A close below 343.7 |

The skew is about balanced on Entry A, with a small loss and a small gain both likely. It is negative on Entry B: under 1R against a 0-of-8 local base rate.

## 6. Rating

- **(a) Entering today at about 351 (mid-range): bear case MODERATE.**
  - The loss risk is low, but the reward is about 0.7R to the range top, with no trigger and no catalyst.
  - It is dead money more than danger.
- **(b1) Conditional Entry A (346-347.5, stop 340-343): bear case WEAK-to-MODERATE.**
  - The structure (about 2R, low volatility, defined floor) is the best on the sheet.
  - Main objections: a time-out is likely, the upside is capped near 358, and a 341-343 stop sits inside the support band.
  - Prefer a stop below 340.5 (e.g. 339.5, still within 7%).
- **(b2) Conditional Entry B (close >358.54, target 375): bear case STRONG.**
  - 0 of 8 recent range breakouts worked.
  - Under 1R to 375.
  - Discretionary insider sales sat at these levels.
  - If used at all, require the quant's stricter test: a close above the 360.8 all-time high that holds 2 sessions.

**Single strongest bear argument:** AAPL's breakouts from this same range have failed 8 times in a row since September (0 targets, 6 stops). Without a catalyst until the 01-28 earnings, the realistic best case is a 20-day flat time-out that ties up a slot.
