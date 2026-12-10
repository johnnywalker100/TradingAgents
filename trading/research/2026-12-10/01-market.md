# 01 - Market and macro (Macro Strategy), Thu 2026-12-10

Run time about 09:45-10:00 ET. The regular session is open: Robinhood `get_equity_quotes` shows `state: active` with trades at 14:45Z.
Skills followed: market-brief, macro-outlook and sector-review.

## Session so far (intraday, as of about 14:45Z, about 15 minutes after the open)
| Gauge | Level | Change | Source |
|---|---|---|---|
| SPY | 723.78 | -0.13% vs 724.75 | Robinhood quotes, 14:45Z |
| QQQ | 656.04 | +0.36% vs 653.69 | Robinhood quotes, 14:45Z |
| IWM | 269.77 | -0.98% vs 272.44 | Robinhood quotes, 14:45Z |
| 10Y yield | 4.971% | +3.4 bp | Tauric `get_cross_asset`, 14:30Z |
| 5Y yield | 4.830% | +5.2 bp | Tauric `get_cross_asset`, 14:30Z |
| VIX | 22.05 | +1.32 (+6.4%) | Tauric `get_cross_asset`, 14:25Z |
| DXY | 105.28 | +0.60%; the 52-week high is 105.31 | Tauric `get_cross_asset`, 14:35Z |
| WTI crude | 82.89 | +1.1% | Tauric `get_cross_asset`, 14:35Z |
| Gold | 3,798.7 | -0.1% | Tauric `get_cross_asset`, 14:35Z |

**Sectors** (Tauric `get_equity_sectors`, 14:45Z): XLK +0.65%, XLC +0.25%, XLY -0.15%, XLE -0.35%, XLF -0.39%, XLRE -0.40%, XLU -0.70%,
XLV -0.97%, XLP -1.14%, XLI -1.31%, XLB -1.51%. Only two of eleven sectors are up. Tauric's `get_equity_sector_rotation`
reads **risk-on** (XLK, XLC and XLY lead; XLP, XLI and XLB lag; spread 2.15 pts). In our reading the leadership is narrow:
it is semis and AI after Broadcom's beat, while breadth is poor (small caps -1%, cyclicals and defensives both down).

**Why it moved:**
- **CPI was in line.** November headline CPI was -0.1% m/m and 3.7% y/y; core was +0.2% m/m and 2.9% y/y, both matching
  the Dow Jones consensus. Energy fell 4.6% and gasoline 8.6%; shelter rose 0.4%. The CNBC piece said futures stayed
  "sharply negative" and Treasury yields rose after the release (CNBC art_2zJt, 2026-12-10 13:33Z).
- **AI leadership from Broadcom.** FQ4 adjusted EPS was $3.91 vs $3.81 expected, revenue $35.44B vs $34.88B, and the FY27
  AI semiconductor revenue guide was raised to $125B from $115B (CNBC art_2zEa; actuarialpost art_2zFW, 2026-12-10).
  Adobe fell 6.5% premarket on a weak FY27 revenue guide, and Target was downgraded by Goldman.
- **Retail spending is cooling.** The CNBC/NRF Retail Monitor had November retail sales +0.2% m/m and +3.4% y/y, the
  weakest since June 2025. Home sales had their biggest annual decline since 2010 (art_2zE7, 2026-12-10).

## Macro backdrop (macro-outlook)
- **Fed.** On 12-09 the Fed hiked 25 bp to 4.00-4.25% in a unanimous 12-0 vote under Chair Warsh. It was the second hike
  of 2026. The median dot puts the rate at 4.6% at end-2027 (two more hikes): nine officials are at 4.625%, eight at
  4.875% and one at 3.625%. The 2027 core PCE projection was raised to 2.7% from 2.5%, and inflation is not projected
  back at 2% until 2029 (ibtimes art_2zGa, 2026-12-10; Tauric `get_market_digest` 2026-12-10). The market prices
  further hikes in January and March (digest). Effective fed funds was 3.89% on 12-08 (Tauric
  `get_central_bank_rates`, before the hike took effect). The ECB deposit rate is 2.50% (12-10).
- **Curve** (Tauric `get_yield_curve`, curve date 2026-12-08, a 2-day publication lag): 1M 4.29, 3M 4.37, 2Y 4.83,
  5Y 4.85, 10Y 5.01, 30Y 5.38. The 2s10s is +18 bp, computed, and positive. The long end is near cycle highs (10Y 52-week
  range 3.956-5.364).
- **Credit** (Tauric `get_credit_spreads`, 2026-12-08 OAS): BBB 1.20, BB 2.14, B 3.97, CCC 13.59. IG and HY are calm; CCC
  is wide. There is no systemic stress.
- **Volatility** (Tauric `get_volatility_term_structure`): spot VIX 22.05 intraday. On the 12-09 close VIX9D was 21.69 and
  VIX3M 22.08, so the curve is back in **contango** (slope 1.35). The FOMC event premium has bled out, though spot VIX is
  higher again this morning.
- **Growth and labor** (from Tauric's SPY report, data session 12-09): Q3 real GDP +4.3% (Tauric's macro dataset; we
  flagged yesterday that news reports 3.4%, so treat this figure with care), unemployment 4.0% (Nov), initial claims 181k
  (week ending 11-28), UMich sentiment 51.5 (Nov), 30Y mortgage 7.21%.

## Tauric's daily index reports (Tauric's opinion; data_session 2026-12-09, prepared_for 2026-12-10, not stale)
| ETF | Tauric stance (12m) | Key points from Tauric |
|---|---|---|
| SPY | neutral | Close 724.75 is below the 50-session average (751.28, -3.5%) and the 200-session average (733.06, -1.1%). MACD is negative but improving and the histogram is positive but fading. ADX is 32.6. CAPE is 40. Nvidia weight is 7.6%. |
| QQQ | neutral | Close 653.69 is below the 50-session average (692.87, -5.7%) and the 200-session average (685.01, -4.6%). Forward P/E is 17.5, the lowest since 2016. Short interest is 11%. Risks: AI capex doubts and Nvidia reporting weaknesses. |
| IWM | neutral | Close 272.48 is below the 50-session average (275.56) and the 200-session average (279.30). RSI is 48. Tudor holds $8.75B of IWM puts. Tauric cites the small-cap earnings-rotation narrative against rate risk. |

## Catalysts in the next two weeks
- **Fri 12-11, 23:59 ET: federal funding lapses.** The House passed a clean CR through 3-19-2027 by 344-74 on 12-09; the
  Senate prefers a "megabill" and its timing is unclear (aa.com.tr art_2yI0; CNBC art_2yBp). A weekend shutdown is a
  real possibility. It would be the fourth since 2025 (csmonitor art_2y3Z).
- House vote on the FY27 NDAA, including an 18-month ban on Blackwell exports to China (digest art_2xSR). This matters
  for NVDA and semis.
- Fri 12-18: December quad witching (third Friday; calendar inference).
- Mon 12-21: Anthropic joins the Nasdaq-100 (Tauric QQQ report).
- November PCE is expected around 12-23 (date not confirmed in the data). The December jobs report is in early January.
  The US-China trade truce expires 1-10-2027 (digest).
- New Section 301 tariffs of up to 20% on 14 partners have been recommended by USTR (digest art_2z0H).

## Read
The two big binary events of the week (FOMC and CPI) have passed without a shock: the hike was priced and CPI matched.
What remains is a hawkish backdrop: more hikes are projected, the 10Y is about 5%, DXY is at its 52-week high, and the
indices are still below their 50- and 200-day averages. Breadth this morning is poor outside AI semis. A shutdown risk
lands at the weekend. Volatility is elevated (VIX about 22) but not stressed, and credit is calm.

**Verdict: neutral.** Selective new 1-4 week long swings are allowed only in names with their own strength and a
defined stop. It is not risk-on, because the indices are below their trend averages, breadth is narrow, yields and the
dollar are rising, and the Friday shutdown deadline is still open. It is not risk-off either, because CPI was in line,
credit is calm and VIX is in contango with no stress signals. Size small, and prefer waiting for a close-based
confirmation over buying intraday.
