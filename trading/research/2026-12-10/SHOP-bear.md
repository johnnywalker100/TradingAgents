# SHOP, devil's advocate (thesis-review), Thu 2026-12-10

Role: devil's advocate on the research team. Research only (paper mode). No Robinhood tool was called and no order was placed, reviewed, changed or cancelled.
No new data was fetched (0 Tauric requests). Every figure below comes from the existing record: `01-market.md`, `02-sweep.md`, `02-sweep-stocks.md`,
`SHOP-equity.md`, `SHOP-macro.md`, `SHOP-quant.md`, `SHOP-risk.md`. "(inference)" marks my judgement.
Skills followed: thesis-review (counter-case, pre-mortem, variant perception, thesis-breaking risks) and scenario-analysis (bull/base/bear).

## The thesis under review
Long SHOP for 1-4 weeks. Entry A: a daily close above 156.3 (last 154.15). Entry B: a pullback limit at 147.5-148.5.
Stop max(143.3, 0.93 x entry). Targets 165 / 174. Rules: $250 max, stop no more than 7% below entry, 20-day max hold.

Stop arithmetic (computed): at 156.5 the stop is 145.55 (0.93 x entry), risk 10.95 = 7.0%. At 148.0 the stop is 143.3, risk 4.7 = 3.2%.

## 1. The strongest case against

1. **SHOP's own breakout signal has lost money this year.** In the last year, the first close above both the 20-day high and the SMA50 hit -7% before +7% in **9 of 13** cases (69%). The median 20-session return after the signal was -1.6%, against +4.0% for a random day over 2 years (SHOP-quant section 4). Entry A buys exactly that signal. Six named failed breakouts include 2026-08-13 (-18.8% in 20 sessions) and 2026-10-09 (-12.8%).
2. **The reward does not pay for the risk on Entry A.** From 156.5, T1 at 165 is +5.4% and the rule stop is -7.0%: about **0.78R**. The quant's version (stop 143.3) was 0.64R. The historical T1-first rate of 54-59% makes the expectancy about zero (SHOP-quant: about -0.1% over 1y, +0.2% over 2y). T2 at 174 was hit first in **1 of 13** one-year events.
3. **The stop sits inside normal noise.** ATR14 is 8.2-8.7 (5.3-5.7% of price), so a 7% stop is only about **1.24 ATR**. Even outside earnings, the -7% touch probability within 20 sessions is **68%**, and the simulation is stop-first 51% / target-first 47% (SHOP-risk section 1).
4. **The trigger sits inside a band that has rejected price twice.** The 155.4-157.3 band rejected price on 12-07 (high 156.24, close 147.02) and 12-09 (high 157.27, close 154.08). Today's high was 155.40. Above it, the Ichimoku cloud top is at 162.2 and the old October floor at 163.3-165.4, so T1 lies *in* the resistance, not beyond it. Stochastic %K is 82 and CCI 161 after +15.5% since 11-25, so the stock is short-term stretched.
5. **The 12-07 gap is unfilled.** The 12-07 BFCM/Muse move came from about 141.7. A gap fill to about 141-142 is below both entry stops. The risk file names this the most likely losing path (about 50%).
6. **Valuation versus the rate path.** SHOP trades at about 92x trailing / 62.5x forward EPS and about 65-69x FCF, with a real 10Y near 2.9%. The Fed has hiked twice and dots project two more, with about 70% odds of a January hike. A long-duration multiple faces higher-for-longer with no earnings catalyst until 2027-02-10 to re-rate it.
7. **The good news is already known.** BFCM GMV of $18.1B (+24%) is the bull story, and Deutsche notes Black Friday fell to about 4.8% of Q4 GMV from 5%. The analyst count is unchanged, with no new rating or target change since 12-08. AI-agent orders are about 0.02% of revenue. There is no fresh catalyst inside the window (SHOP-equity).
8. **Supply and beta.** Three Form 144s (12-01 x2, 12-04) point to affiliate selling into strength at 153-157. The 60-day beta is 1.79 and rising, into a Friday shutdown deadline (12-11 23:59 ET), quad witching 12-18 and the 2027-01-10 truce expiry. SHOP's real downside channel this quarter is risk-off days: -5.3% on 11-19 and -6.3% on 11-20 (SHOP-macro).

## 2. Pre-mortem: three weeks out, the trade hit its stop. What most likely happened?

**Entry A (close >156.3, fill about 156.5, stop about 145.5).** Most likely, the close above 156.3 was a one-day poke into the 156-162 band, like 12-09's 157.27 high. Within 2-4 sessions, a risk-off day did the rest:
- either a weekend-shutdown Monday or an AI/growth wobble of the 11-19/11-20 kind;
- with beta 1.8, a 2-3% SPY dip became -4 to -6% in SHOP;
- the 12-07 gap toward 141-147 began to fill and took the 145.5 stop.

This is the base-rate outcome: 9 of 13 one-year events and the 08-13 and 10-09 analogues. It needs no news at all.

**Entry B (148, stop 143.3).** It was filled because the market was already falling:
- a limit at 147.5-148.5 fills on the way down to the 12-07/12-08 lows;
- the momentum that carried price there continued into the 12-07 gap fill (about 141.7) and the SMA20 (141.2);
- that is 1-2 points below a stop only 0.57 ATR under entry.

This adverse selection is the main weakness of the pullback entry: a 3.2% stop on a stock that moves 3.6% a day is noise, not a thesis test.

## 3. Variant perception: is there an edge?

**What consensus believes**
- Street: buy (43 of 56 buy or strong buy; 1 sell). Mean target 176.96 (+14.8%), median 180.
- Tauric: positive, and its 12-09 deep run came back positive.
- Price action: the stock has already re-rated +21.7% over 3 months (+25.8pp vs SPY) and recovered its SMA50.

**Where the thesis differs.** Nowhere. The thesis is consensus, with a momentum trigger on top. The fundamental drivers (BFCM, AI commerce, Q4 guide) are public, and the stock has priced them since 11-25. There is no variant view, so the only possible edge is technical. That edge is negative in SHOP's own one-year history for the breakout entry, and unproven but better for the pullback entry (2y T1-first on a close-based stop 67%).

**Conceded.**
- The 2-year numbers are kinder than the 1-year numbers (44% target-first at +/-7%; 59% T1-first on the trade-scaled rule).
- Relative strength is real and is the best on the shortlist.
- The balance sheet is clean (no debt, $4.7B cash), and no earnings fall inside the hold.

The bear case is about timing and payoff, not quality.

## 4. Thesis-breaking risks

| Risk | Likelihood (1-4 wk) | Early sign |
|---|---|---|
| Failed breakout / 12-07 gap fill to about 141-147 | High, about 50% (SHOP-risk sim; base rate 69% 1y) | A close back below 154 within 2 sessions of the trigger; a close below 147.0; up-days on falling volume |
| Risk-off beta day (shutdown Monday, AI/growth scare) | Moderate, 30-40% | No CR by Friday afternoon; VIX close > 25; QQQ below its 12-07 low; SPY below 714.5 |
| Rate repricing hits the 62x forward multiple | Low-moderate | 10Y > 5.05-5.15%; January hike odds near 100% (Nov PCE about 12-23) |
| Tariff and dollar hit to merchant GMV | Low in the window, but rising into the 01-10 truce expiry | Xi-Trump meeting fails; Section 301 at the top of its range; DXY above 105.31 |
| Insider and affiliate supply | Low-moderate | New Form 4 sales by executives or the founder |

## 5. Scenarios (20-session horizon, from about 156.5 on Entry A)

| Case | Drivers | Implied path | Signs it is unfolding |
|---|---|---|---|
| Bull | Close holds above 157.3, 10Y < 5%, CR passes, risk-on into year-end | 162-165 (T1); 174 is unlikely (8% 1y) | Two closes above 157.3 on volume above 7.3M; QQQ reclaims its 50d |
| Base | Range 147-162 inside the cloud; no catalyst | Flat to -3% at time-out, or a T1 touch then a fade | Inside days, ADX staying below 20 |
| Bear | Breakout fails, beta day, gap fill | 141-146: stop hit (-7%, worst non-earnings fill -8.8%) | A close below 154 then 147 |

The skew is negative on Entry A: about +5% to the realistic target against -7% to the stop, with stop-first odds of 50% or more. On Entry B it is roughly symmetric to mildly positive: +11.5% to T1 against -3.2%, but the stop will very likely be hit.

## 6. Rating

- **(a) Entering today at about 154: bear case STRONG.**
  - The trigger has not printed.
  - Price is mid-band under a twice-rejected ceiling.
  - Beta 1.8 into the Friday shutdown deadline.
  - Nothing argues for it, and the team's own plan does not call for it.
- **(b1) Conditional Entry A (close >156.3): bear case MODERATE-to-STRONG.**
  - It buys SHOP's own losing signal (69% stop-first over 1y).
  - The pay-off to T1 is under 1R, and T1 sits in resistance.
  - If taken anyway: require a close above **157.3** (not 156.3), preferably on above-average volume and not on Friday 12-11; use a 1-share size and a stop of 0.93 x fill.
- **(b2) Conditional Entry B (147.5-148.5): bear case MODERATE.**
  - The R:R is genuinely better.
  - But the 143.3 stop is 0.57 ATR away, so it is likely to be shaken out, and the fill comes with adverse momentum.
  - Consider requiring a held daily close at 146-149 (a reversal day) before buying, rather than a resting limit. Keep the stop within the rule (0.93 x 148 = 137.6, so a stop near 140.5 below SMA20 is allowed and is more robust; it is the quant's choice).

**Single strongest bear argument:** in the last year, SHOP's breakout entry has hit -7% before +7% in 9 of 13 cases, and here it pays under 1R to a target that sits inside resistance.
