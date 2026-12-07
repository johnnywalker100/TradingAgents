# SHOP macro view, 2026-12-07 (Mon)

Role: Macro Strategy. Research only. No Robinhood or order tool was called.
Question: is SHOP a good 1-4 week long swing entry today on the macro backdrop, and what would invalidate it?

SHOP is long-duration growth (~87x P/E and ~65x FCF per the Tauric thesis), so **rates** matter most. It is also
exposed to consumer spending through merchant GMV, so **consumer demand** matters second.
Every figure gives its period, the date it became known, and its source id. Inferences are marked **[inference]**.

## 1. Rates (the main driver for a long-duration stock)

| Indicator | Value | Period | Known | Source |
|---|---:|---|---|---|
| 10Y Treasury CMT | 5.08% | 2026-12-03 | 2026-12-04 | `series:us.treasury.cmt_yield.10y` |
| 10Y live | ~5.01%, -1.2bp | 2026-12-07 14:31Z | live | 01-market.md |
| 5Y Treasury CMT | 4.92% | 2026-12-03 | 2026-12-04 | `series:us.treasury.cmt_yield.5y` |
| 10Y TIPS breakeven | 2.11% (y/y -0.15pp) | 2026-12-04 | 2026-12-04 | `series:us.inflation.breakeven.10y` |
| 5Y TIPS breakeven | 2.12% | 2026-12-04 | 2026-12-04 | `series:us.inflation.breakeven.5y` |
| Fed funds effective | 3.89% | 2026-12-03 | 2026-12-04 | `series:us.fed_funds.effective_rate` |
| SOFR | 3.91% | 2026-12-04 | 2026-12-07 | `series:us.sofr.rate` |
| MOVE | 94.88, up from 90.43 (+4.9%) | 2026-12-07 14:32Z | live | `series:us.volatility_index.move` |

- **Real yield.** **[inference]** The 10Y real yield is about 2.97% (5.08 nominal on 12-03 minus 2.11 breakeven on 12-04). Tauric's `real_yield` field is temporarily unavailable. A real rate near 3% is a heavy discount-rate headwind for an 87x P/E name.
- **Fed odds, read as prices.** CME FedWatch priced 94.6-95% for a 25bp hike on 12-09 (news 2026-12-04, art_2tcB and art_2t09). On 12-03 it priced 8.8% for 50bp (art_2rdk). Futures imply about two more hikes by June 2027 (CNBC 2026-12-04, art_2tys).
- **Fed views.** Citi added a January 2027 hike (2026-12-03, art_2rdk). About 60% of the 93 Reuters-poll economists see another hike early in 2027 (2026-12-02, art_2pU2). Waller floated 50bp (news 11-18, via 01-market.md). The dot plot on 12-09 is the main event for a duration-sensitive name.

## 2. Consumer demand (the second driver, through merchant GMV)

| Indicator | Value | Period | Known | Source |
|---|---:|---|---|---|
| Retail sales, total | +0.21% m/m, +6.82% y/y nominal | 2026-10 | 2026-11-17 | `series:us.retail_sales.total.sa` |
| Retail sales ex food services | +0.21% m/m, +6.79% y/y | 2026-10 | 2026-11-17 | `series:us.retail_sales.ex_food_services.sa` |
| Personal consumption, nominal | +0.28% m/m, +6.44% y/y | 2026-10 | 2026-11-25 | `series:us.personal_consumption_expenditures.nominal.sa` |
| PCE price index | 3.84% y/y | 2026-10 | 2026-11-25 | `series:us.pce_price_index.headline.sa` |
| Real disposable income | +0.51% m/m, +1.61% y/y | 2026-10 | 2026-11-25 | `series:us.disposable_income.real.sa` |
| Saving rate | 4.1% (Sep 3.6%, year-ago 4.9%) | 2026-10 | 2026-11-25 | `series:us.personal_saving_rate.sa` |
| UMich sentiment | 51.5 (Oct 48.0, year-ago 51.0) | 2026-11 | 2026-11-20 | `series:us.consumer_sentiment.umich.nsa` |
| Conference Board confidence | 103.3, +11 pts, highest since Jan 2025 | 2026-11 | 2026-11-30 | news art_2n8b |
| Unemployment / payrolls | 4.0% / -6k, with Sep and Oct revised down a combined 78k | 2026-11 | 2026-12-04 | `series:us.unemployment_rate.u3.sa`; art_2tcB |
| Real GDP | +4.3% SAAR | 2026-Q3 | 2026-11-25 | `series:us.gdp.real_growth_rate.sa` |

**[inference]** Spending is growing about 6.5-6.8% y/y in nominal terms against prices up about 3.8% y/y. That leaves real growth near 3%, carried by higher-income households. Real income is growing only 1.6% y/y and the saving rate is below year-ago. The consumer is spending but has little cushion.

**Holiday data (dated):**
- Adobe: US online sales from Thanksgiving through Cyber Monday were $48.6B, up 9.9% y/y, a record. Adobe's full-season forecast is up 6.7% (2026-12-06, art_2uOe).
- Mastercard SpendingPulse: Black Friday up 5.8% (2026-11-30, art_2n8b).
- NRF: Nov-Dec holiday spending seen up 4.2% and above $1T for the first time (2026-11-30, art_2mMX).
- BofA Institute: trading down is at its highest since 2021, and private-label unit share is a record 23.7% (art_2uOe). Spending is skewed to high-income households, and BNPL use is rising (art_2n0B, art_2trA).
- **Shopify BFCM.** Merchants sold a record $18.1B globally, up 24%. AI-channel orders rose 6.6x, Shop Pay handled 46% of orders, and 17% of orders were cross-border (published Sat 2026-12-06, art_2uXH and art_2uOe).
- Deutsche Bank: Black Friday alone ($7.6B) is about 4.8% of the Street's Q4 GMV estimate, a share shrinking since 2023 (Tauric thesis).

**[inference]** SHOP is up about 9.2% today (154.73, movers 14:47Z, 02-sweep.md). The 12-06 weekend BFCM release is the most likely reason. No 12-07 article tied to SHOP was found (`list_news` instrument=SHOP since 12-05 returns only the 12-06 BFCM pieces). The gap is therefore a reaction to news already known about consumer demand, not a macro change.

## 3. Cross-asset and tape

- Tauric sector rotation is **risk-off**. XLY (discretionary) is -1.63% and XLK -1.75% today. XLC, XLRE and XLP lead (14:46Z, 01-market.md).
- VIX is 23.37 and rising, DXY is 104.68 near its 52-week high, and WTI is 83.29 (01-market.md).
- Credit spreads are calm: BBB 1.17, B 3.81 (2026-12-03).
- QQQ is below its 50d and 200d. SHOP's high beta to Nasdaq leaves it exposed to the NVDA governance story and the SpaceX lockup on 12-08 (01-market.md).

## 4. How SHOP traded around past macro shocks (Tauric `get_security_history`, adjusted closes)

| Event | Window | SPY | SHOP |
|---|---|---:|---:|
| FOMC hike, 2026-09-16 (art_18MT) | day | -0.44% | +0.08% |
| CPI release, 2026-10-14 | day | -1.08% | **-2.28%** |
| CPI release, 2026-11-10 | day | -0.37% | **-3.58%** |
| CPI to one week later | 11-09 to 11-17 | -2.69% | **-6.68%** |
| Tech / AI rout, 2026-11-20 | day | -3.64% | **-6.25%** |

**[inference]** In this cycle SHOP has fallen 2-4x as much as SPY on inflation and rate scare days. It sold off on both recent CPI releases. The 09-16 hike was priced in and did not hurt it, so the risk sits in the *surprise* (dots or CPI), not in the expected 25bp.

## 5. Read

- **Two forces pull in opposite directions.** The company-level demand signal is strong (record BFCM, GMV +29%, Tauric 12-month stance positive). The macro channel that matters most for its multiple is hostile. Real 10Y is near 3%, the Fed is hiking with more priced, MOVE is rising, and the rotation is risk-off away from XLY and XLK.
- **The timing is poor.** Today's +9% gap prices in the good demand news. The binary rate events, the 12-09 dot plot and the 12-10 CPI, are still ahead. SHOP has a record this cycle of falling 2-6% on CPI and risk-off days.
- **[inference]** The macro edge is negative for an entry *today*. It turns neutral-to-positive only after the 12-09 and 12-10 events pass without a hawkish surprise.

## 6. Verdict

**SHOP: not a good entry today on macro grounds. Wait.**

- Do not buy the gap into FOMC and CPI.
- Re-assess after the 12-10 CPI. If the dots show two or fewer 2027 hikes, CPI core comes in at 0.3% m/m or lower, the 10Y holds at or below about 5.0%, and SHOP holds above about 146-150 (02-sweep.md levels), the macro case supports a swing long. Position size should reflect a stop risk of about 7%.

**What would invalidate a SHOP long (or keep the "wait"):**

1. **A hawkish rate surprise.** A 50bp hike, a dot plot with three or more 2027 hikes, or Warsh signaling tightening without a limit. The market tells would be the 10Y breaking above about 5.10-5.15%, the real 10Y above about 3%, and MOVE above about 110.
2. **Hot November CPI (12-10).** Core at 0.4% m/m or higher, and breakevens rising with nominal yields. SHOP fell 2.3% and 3.6% on the last two CPI days.
3. **The consumer cracking.** Another negative payroll print or an unemployment jump (a rising Sahm reading from -0.03), weak November retail sales (release mid-December, inside the window), or the trade-down / BNPL stress spreading to the middle-income consumer.
4. **The risk-off tape deepening.** VIX above about 28, QQQ losing its 11-20 and 11-25 lows (about 606-608), or a shutdown on 12-12 combined with NVDA contagion. SHOP's beta makes it a source of cash in that kind of tape.
