# SHOP macro view, 2026-12-09 (Wed, FOMC day)

Role: Macro Strategy. This is research only (paper mode). No Robinhood or order tool was called.
Question: is SHOP a good 1-4 week long swing entry today, judged on the macro backdrop, and where is it invalidated?
This file updates `2026-12-08/SHOP-macro.md`. That file has the CPI m/m table, the Fed pricing, the tariff and
consumer items, and the scenario grid. They are only summarized here. Every figure carries its period, the date it
became known, and its source. **[inference]** marks my reasoning.

## 1. Rates: SHOP's dominant macro channel

| Item | Value | Period / known | Source |
|---|---|---|---|
| 10Y yield, live | 4.985% (-1.9bp; day range 4.971-4.989) | 2026-12-09 14:35Z | Tauric `get_quotes` `series:us.treasury.yield_index.10y` |
| 10Y CMT, settled | 5.01% | 12-07, known 12-08 21:30Z | Tauric `get_tips_breakevens` |
| 5Y CMT | 4.84% (12-07); 4.816% live | known 12-08; 14:30Z | `get_tips_breakevens`; 01-market.md |
| 10Y / 5Y breakeven | 2.13% / 2.13% | 12-08, known 12-08 22:31Z | `get_tips_breakevens` |
| 10Y breakeven path | 2.19 (11-18) -> 2.12 (11-24) -> 2.18 (12-01) -> 2.11 (12-04) -> 2.13 (12-08) | daily | `get_series_observations us.inflation.breakeven.10y` |
| **Real 10Y / real 5Y** | **~2.86% / ~2.69%** [inference: live nominal minus 12-08 breakeven; Tauric `real_yield` = null, `temporarily_unavailable`] | 12-09 | computed |
| MOVE | 91.39 (-2.27% vs 93.51; 52w 55.77-115.02) | 12-09 14:32Z | `get_rate_market_indicators` |
| EFFR / SOFR | 3.89% (12-07) / 3.91% (12-08) | known 12-08 / 12-09 | `get_rate_market_indicators` |
| DXY | 104.61 (-0.12%; 52w high 105.31) | 12-09 14:40Z | `get_quotes` |
| TLT | 80.84 (+0.57%) | 12-09 14:50Z | `get_quotes` |

- **[inference]** Breakevens are flat at about 2.1-2.2% for three weeks. All of the move in nominal yields is in
  *real* yields, near 2.9%. That is the most hostile discount-rate input for a ~87x P/E name (Tauric thesis, per the
  12-07 file). MOVE has fallen 4.6% in two sessions (95.81 on 12-08 to 91.39), so the bond market is not bracing for
  a shock.
- Pre-FOMC framing: the dot plot is expected to show **one** more hike in 2027. The market discounts **two**, so
  ING expects a "balanced-to-hawkish" tone from Warsh (CNBC, 2026-12-09 09:48Z, art_2y05). DB also sees one; futures
  price about two (dailyforex, 12-09, art_2y8Q). The 10Y is "steady at 5.03%" in one 07:17Z report (art_2y8Q). It
  was 4.985% by 09:48Z (art_2y05) and at 14:35Z (Tauric).
- **[inference]** On the dots alone, the asymmetry leans slightly dovish against market pricing: a median of one hike
  in 2027 would be below the two that futures price. The risk is the press conference and Thursday's core CPI
  (consensus +0.2% m/m, 2.9% y/y; CNBC art_2y05 now shows headline at 3.8% y/y against 3.7% in Kiplinger art_2xeL).

## 2. How rate-sensitive SHOP is right now

- **Event-day record** (Tauric `get_security_history`, 12-07 file): hike day 09-16 +0.08% (SPY -0.44%); CPI 10-14
  -2.28% (SPY -1.08%); CPI 11-10 -3.58% (SPY -0.37%); 11-09 to 11-17 -6.68% (SPY -2.69%); tech rout 11-20 -6.25%.
  **[inference]** An expected hike is a non-event. An inflation or real-yield surprise moves SHOP 2-4x as much as SPY.
- **Today it is trading idiosyncratically.** SHOP is 153.74 (+1.92%, range 150.19-154.65) while IGV (software) is
  102.27 (-0.37%) and QQQ is +0.35% (Tauric `get_quotes`, 14:50Z). The catalyst in the news: BFCM GMV $18.1B (+24%),
  AI-channel orders up 6.6x (fool.com, 2026-12-09, art_2yem). **[inference]** The day's bid is company-specific,
  not a rates or duration rally. Software as a group is not confirming it.
- 10Y band: 4.85 (11-25 low) to 5.12 (11-16), pivot 5.0% (12-08 file, `us.treasury.cmt_yield.10y`). Today it sits
  just under the pivot.

## 3. Other channels (no change of substance since 12-08)
- **Consumer:** online holiday spending is running about 3x the in-store pace (Mastercard: online +11%, store +3.6%;
  art_2vY6, 12-07). Real holiday spending is only +1.1% (Visa via art_2vWs, 12-07). LULU cut its outlook on slow
  Thanksgiving-weekend sales (art_2yem, 12-09). **[inference]** Spending is shifting online rather than growing, which
  is a relative positive for SHOP.
- **Tariffs:** Trump threatened tariffs of up to 300% on firms that do not build US factories (art_2vfu, 12-07).
  Section 301 hearings begin 2027-01-25, outside the window. No new de minimis action. Neutral for the window.
- **Fiscal:** the House package funds most agencies through 2027-03-19 at current levels (aa.com.tr, 12-09 03:15Z,
  art_2xJn). **[inference]** That lowers the chance of a shutdown shock on 12-11. Slight positive for risk appetite.

## 4. Reaction map (12-09 FOMC / 12-10 CPI), inference
| Outcome | Tell | SHOP |
|---|---|---|
| Hawkish: median 2027 dot >= 2 more hikes (>= 4.9%), Warsh hawkish, core CPI >= 0.3% | 10Y > 5.10, real 10Y > 3.0, MOVE > 100, DXY > 105.3 | -4% to -8% over 1-3 sessions, back to 140-146 (consistent with the 10-14 and 11-10 CPI days) |
| Base: 1 hike in dots, core 0.2-0.3% | 10Y 4.92-5.05 | range 146-157; decided at 154-156.3 resistance |
| Dovish: 1 or no hike in dots, "data-dependent" tone, core <= 0.2% | 10Y < 4.90, MOVE < 90 | breakout through 156.24; 162-168 in 1-4 weeks |

## 5. Verdict
- Macro is unchanged to slightly better than 12-08: 10Y under 5%, MOVE lower, dots expected below futures pricing,
  shutdown risk lower. But real yields near 2.9% are the binding constraint, and SHOP is pressing resistance into two
  binary events it has historically reacted badly to. **[inference]** Buying today means buying the event, not a
  setup. Entry conditions are unchanged: after CPI, either a pullback to 146-150 with the 10Y at or below 5.00% and
  core at or below 0.25%, or a daily close above 156.3 with the 10Y below 4.95%.
- **Invalidation (macro):** a hawkish dot plot (median 2027 at or above 4.9%, i.e. two or more further hikes) or a
  hawkish Warsh; a hot core CPI (>= 0.3% m/m); the 10Y CMT closing above 5.10% or the real 10Y above 3.0%; MOVE above
  100-105. Price: a daily close below 140.9 (SMA20).

**Verdict: headwind (mild) for a 1-4 week long today.** Real 10Y is ~2.9% and SHOP is the most rate-sensitive name of
the three. It becomes neutral to tailwind only if FOMC and CPI pull the 10Y below about 4.90%. **Invalidates
(confirms the headwind):** a median 2027 dot at or above 4.9%, core CPI at or above 0.3%, or the 10Y above 5.10%.
