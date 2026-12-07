# 02 Symbol sweep, 2026-12-07 (Mon)

Research only. No orders were placed or changed, and no Robinhood tool was called.

**Sources and dates.** The research reports are Tauric `get_security_research`, all `data_session 2026-12-04`, `prepared_for 2026-12-07`. Theses are Tauric `get_security_thesis`; each one's generation date is given in the table. Earnings dates come from Tauric `get_security_calendar`, pulled 2026-12-07. Technicals come from Tauric `get_security_technicals`, computed through the 2026-12-04 close. Daily bars come from Tauric `get_security_history` (`split_dividend_adjusted`, through 2026-12-04). Intraday prices for 12-07 come from Tauric `get_equity_movers` at 14:47Z. The movers that were picked are SHOP, DASH and RBLX (12-07 gainers list). MOD (+38%), IONQ, TCOM, FIGR, BLSH, DUOL and HRB were skipped because of the gap size, ADR or IPO status, or size.

**Stance horizon.** "Tauric stance" is Tauric's **12-month** opinion: positive means more than +10% total return expected, neutral means -10% to +10%. It is not a swing signal.

**Freshness.** No report carries `freshness.stale: true`. The research `freshness` blocks in these responses have no `stale` key, only `through 2026-12-04`. Every history response returned `stale:false`. Because 12-04 is the latest completed session, every report counts as current.

**Method notes.**
- SMA20 is the Bollinger middle band (`bb_middle`, 20-period).
- The 1m return is close 2026-11-04 to close 2026-12-04, and the 3m return is close 2026-09-04 to close 2026-12-04. Both are computed with python from the history bars, and relative strength (pp) is measured against SPY over the same window. SPY was -5.1% over 1m and -5.2% over 3m.
- History was pulled from 2026-09-01 or 2026-09-04, not from 2026-06-01, to save context. Results under about 50 KB came back inline. The 200-day SMA comes from Tauric technicals, so nothing depends on bars older than September.
- Note that 11-04 was a strong up day for several names, such as MSFT and XLF, which inflates their 1m drop.

## 1. Tauric view

| Symbol | Tauric stance (12-mo) | Report data_session / stale? | Key drivers (thesis) | Key risks (thesis) | Upcoming catalysts | Next earnings | One-line read |
|---|---|---|---|---|---|---|---|
| SPY | neutral (report read earlier) | 12-04 / no | Fwd P/E 19, lowest since end-2023; 11-23 rally of +4.73% (thesis 12-07) | CAPE 40, NVDA 7.6% weight, Section 301 tariffs, core PCE 3.3% | FOMC 12-09, CPI 12-10, shutdown 12-12 | n/a (ETF) | Range-bound index, 6.5% below its 779.09 record |
| QQQ | positive (report read earlier) | 12-04 / no | Fwd P/E 17.5, lowest since 2016; Anthropic joins NDX 12-21 (thesis 12-07) | Short interest 11% of shares, chips drove 12 of the 14 pts of drawdown, NVDA material weakness | FOMC 12-09, SpaceX lockup 12-08, ANT added 12-21, NVDA 10-Q | n/a | 12-month view positive, but near term the tape is hostage to NVDA |
| IWM | neutral (report read earlier) | 12-04 / no | Rotation into small and value names; R2000 EPS growth seen beating SPX (thesis 12-01) | Tudor holds $8.75B of puts, 94% odds of a hike, tariffs | Fed in December | n/a | Rotation story, but the price is stuck under its 200d |
| XLK | neutral | 12-04 / no | ~17x expected EPS, cheaper than the SPX; history of fast recoveries (thesis 12-04) | Two daily drops of 6% or more in November, NVDA governance, biggest defensive rotation in 25 years | Fed in December, NVDA call | n/a | Broken trend, and the sector is leading lower today |
| XLF | neutral | 12-04 / no | Insurers helped by higher rates, ~10% YTD (thesis 12-03) | Weak loan demand; 83% of bank executives expect a flat or worse economy | none dated | n/a | Flat and trendless (ADX 6) |
| XLE | neutral | 12-04 / no | Energy EPS +127.6% (FactSet), 2.4% yield (thesis 11-18) | WTI fell 15% in 3 days in November; EIA sees ~$80 crude in 2027; put-heavy options flow | none dated | n/a | Bouncing, but below its 50d |
| XLV | neutral | 12-04 / no | +19% YTD on rotation away from AI; lower volatility than the SPX (thesis 12-02) | Fwd P/E ~22; Break Up Big Medicine Act, CMS "CRUSH" rule, UNH | none dated (past: CMS rule 11-16) | n/a | Defensive leader near its highs |
| NVDA | neutral | 12-04 / no | FQ3 revenue $115.8B (+103%); FY28 guide ~+75% (thesis 12-07) | SEC, CA AG and DOJ probes, S&P CreditWatch, China halt, material weakness and late 10-Q | House Intel hearing 12-09, 10-Q filing, S&P action within 90 days | 2027-02-24 | Too much event risk; -6.9% today (129.26) |
| MSFT | **positive** | 12-04 / no | Azure +48%, RPO $677B, "national champion" designation (thesis 12-07) | ~$170B capex, FCF -23% to -27%, 365 outage, EU gatekeeper ruling | Buyout deadline 12-09, dividend paid 12-10, EU DMA ruling | 2027-01-27 | Good business, falling knife: RSI 27, closed 1% above its 200d |
| AAPL | neutral | 12-04 / no | Record FQ4 ($114.5B), FCF $136B (thesis 12-07) | Gross margin guided to 45-46%, memory costs, ~40x P/E, insider selling | OpenAI reply due 12-18, SCOTUS 2027-01-11 | 2027-01-28 | Strong relative strength, but momentum is fading under its 20d |
| SHOP | **positive** | 12-04 / no (report generated 12-07 13:14Z) | GMV $119B (+29%), record BFCM $18.1B, AI orders 6.6x, Coatue stake (thesis 12-07) | ~87x P/E, Q3 small miss, BF share of Q4 GMV shrinking, data class action | Q4 report (undated) | 2027-02-10 | Positive view with a technical turn; +9.2% today (154.73) |
| DASH | neutral | 12-04 / no | Q3 revenue +34%, NI +91%, 59% US share (thesis 12-07) | DOJ and CA review of the Instacart deal ($1.25B break fee), FTC pricing probe, data breach, Amazon/Uber Eats tie-up | Instacart review (close late 2027 or 1H 2028) | 2027-02-17 | Base-building under its 50d/200d; weak relative strength |
| RBLX | neutral | 12-04 / no | Sensor Tower sees it holding up through GTA 6; India DAU +37% (thesis 12-04) | Child-safety MDL with ~180 families, AZ and KY AGs, Senate bill; mean price target 51.18 (-14% vs close) | AZ AG court response due **mid-Dec (12-15)**, MDL arbitration hearing in January | 2027-02-04 | Strongest momentum, but extended, with a legal date inside the swing window |

## 2. Technicals (close 2026-12-04; Tauric technicals and history)

| Symbol | Close 12-04 | vs 20 / 50 / 200d | RSI(14) | MACD vs signal | 1m / 3m rel. vs SPY | Support / resistance (dates held) | Setup |
|---|---:|---|---:|---|---|---|---|
| SPY | 728.08 | below 734.08 / below 753.89 / below 732.42 | 44.8 | -6.45 > -8.53 (bull cross, below 0) | 0 / 0 (-5.1% / -5.2%) | S 725.67 (12-04 low), 695.45 (11-25 low), 686.75 (11-20 low) / R 741.32 (12-02 high), 753.9 (50d) | neutral |
| QQQ | 654.41 | below 659.77 / below 698.30 / below 684.33 | 45.2 | -10.06 > -13.99 | -0.4 / -3.7pp | S 652.06 (12-04 low), 607.74 and 606.23 (11-25, 11-20 lows) / R 675.47 (12-03 high), 698.3 (50d) | weak |
| IWM | 275.83 | above 273.15 / below 276.09 / below 279.15 | 52.0 | -0.71 > -1.85 | +2.2 / -1.3pp | S 273.63 (12-03 low), 260.84 (11-25 low) / R 278.25 (12-04 high), 279.15 (200d), 286.17 (11-04 high) | neutral |
| XLK | 160.76 | below 163.96 / below 179.29 / below 171.98 | 43.2 | -4.48 > -5.67 | -3.9 / -8.8pp | S 148.39 and 148.09 (11-25, 11-20 lows) / R 168.36 (12-03 high), 172.0 (200d) | weak |
| XLF | 56.44 | below 57.01 / above 56.03 / above 53.95 | 48.3 | 0.018 < 0.082 (bearish) | +0.4 / +2.7pp | S 55.33 (11-25 low), 54.43 (11-20 low) / R 57.56 (12-02 high), 59.20 (11-04 close), 60.04 (11-05 high) | neutral (ADX 6.1) |
| XLE | 62.90 | above 62.29 / below 64.40 / above 59.62 | 48.8 | -0.60 > -0.87 | +4.1 / +4.0pp | S 59.55 (11-24 low) / R 64.24 (12-02 high), 64.40 (50d) | neutral |
| XLV | 185.36 | above 184.22 / above 179.10 / above 161.28 | 55.7 | 0.78 < 1.09 (mild bearish) | **+2.8 / +13.8pp** | S 180.56 (12-01 low), 176.71 (11-20 low) / R 186.20 (12-04 high), 190.21 (11-04 high; 189.66 is the 52w closing high), 192.32 (11-05 high) | **constructive** |
| NVDA | 138.81 | below 156.86 / below 194.42 / below 201.22 | 34.6 | -13.49 > -14.63 | -25.5 / -34.3pp | S 124.30 (11-20 low); 126.54 traded 12-07 / R 152.33 (12-03 high), 159.72 (12-01 high) | weak |
| MSFT | 450.00 | below 500.55 / below 515.95 / above 445.56 | 27.2 | -14.81 < -9.92 (bearish) | -13.8 / -4.5pp | S 446.20 (12-04 low) and 445.56 (200d), with nothing lower in the window / R 478.22 (12-02 high), 500.5 (20d) | weak |
| AAPL | 345.87 | below 351.12 / above 344.52 / above 306.61 | 46.9 | 1.54 < 2.63 (bearish) | +4.1 / +13.4pp | S 343.72 (12-03 low), 340.56 (11-20 low) / R 359.50 (11-27 high), 360.83 (11-13 high) | neutral |
| SHOP | 141.67 | above 141.01 / below 153.68 / above 131.49 | 47.6 | -3.83 > -4.96 (bull cross) | -2.4 / +2.9pp | S 137.53 (12-03 low), 131.85 (11-30 low), 122.83 and 123.74 (11-20, 11-25 double low) / R 153.68 (50d), 153.72 (11-04 high), 162.1 (10-30 high), 165-168 (10-22 to 10-29 closes) | **constructive** (turning) |
| DASH | 171.39 | above 169.36 / below 179.45 / below 180.24 | 48.6 | -2.82 > -4.58 | -8.6 / -13.8pp | S 163.25 (12-01 low), 151.59 (11-20 low) / R 176.50 (12-02 high), 179.5-180.2 (50d/200d) | neutral |
| RBLX | 59.74 | above 52.21 / above 49.72 / above 50.00 | 66.0 | 2.55 > 1.62 | **+26.2 / +43.2pp** | S 56.14 (12-03 low), 51.26 (11-25 low) / R 59.91 (12-04 high, taken out 12-07), 67.25 (12-07 intraday high); no higher resistance in the Sep-Dec window | constructive but extended (z75 2.19) |

## 3. Shortlist

Criteria: a supportive Tauric 12-month view (positive, or neutral with a strong setup), a constructive technical setup, and no earnings through 2026-12-14.

**Event risk applies to every name.** FOMC is 12-09 (+25bp priced), CPI 12-10, shutdown risk 12-12, and the tape is risk-off (context brief 01-market.md). Size small and enter after FOMC/CPI if possible.

### 1. XLV, Health Care Select Sector SPDR (Tauric 12-month view: neutral; strong setup)

- **Why.** XLV is the only sector ETF in this sweep above its 20d, 50d and 200d. It has the best 3-month relative strength among the ETFs (+13.8pp vs SPY), and it fits today's defensive rotation. Tauric's thesis cites +19% YTD on the move out of AI, with lower volatility than the SPX. It is an ETF, so there are no earnings.
- **Entry zone.** 182.5-185.5, a pullback toward the 20d at 184.22 and the 12-02/12-03 closes of 183.84 and 182.52.
- **Stop.** 179.9 daily close, below the 12-01 low of 180.56. That is about 2.2% risk from 184.
- **Target, 1-4 weeks.** 190.2 (11-04 high; the 52w closing high is 189.66), then 192.3 (11-05 high). Reward to risk is about 1.5-2.0x.
- **Risks.** Tauric cites a forward P/E of ~22, above long-term norms. UNH and insurers face regulatory headlines (Break Up Big Medicine Act, CMS rule). MACD is just under its signal line (0.78 vs 1.09), and ADX of 15 means a weak trend.

### 2. SHOP, Shopify (Tauric 12-month view: positive)

- **Why.** Tauric is positive: Q3 revenue +31.6%, operating income +65.6%, FCF margin 22%, a record BFCM, and a mean price target of 176.78 (+24.8%). Technically, MACD crossed up, price reclaimed the 20d and 10 EMA, and it held a double low at 122.8/123.7. Earnings are not until 2027-02-10.
- **Caveat.** It is trading about 154.7 today (+9.2%, movers 14:47Z), right into the 50d at 153.68 and the 11-04 high at 153.72. Do not chase the gap.
- **Entry zone.** 146-150 on a partial gap fill, where the 11-06 to 11-11 closes sat at 148.9-149.3. The alternative is to wait for a daily close above 154 that holds.
- **Stop.** 137.0, below the 12-03 low of 137.53 and the 20d. That is about 7.4% risk from 148.
- **Target, 1-4 weeks.** 162 (10-30 breakdown high of 162.1), then 165-168 (10-22 to 10-29 closes; Ichimoku cloud top 165.13). Reward to risk is about 1.5x.
- **Risks.** Tauric cites ~87x P/E. It is high beta in a risk-off tape, the rate decision lands 12-09, and the reason for today's gap was not checked.

### Near misses (not shortlisted)

- **RBLX.** Neutral Tauric view, with the strongest momentum and relative strength in the sweep. It is extended (z-score 2.19 at 12-04, then +9.6% on 12-07) and trades above the mean and median price targets (51.18 and 51.50). The AZ AG court response is due mid-December (Tauric thesis date 12-15), a binary legal event inside the window. It would only work on a pullback to 56-60 with a stop under 56.1, and only after 12-15.
- **AAPL.** Neutral view and strong relative strength, but it sits under its 20d with a bearish MACD and ADX of 10. It is a watch for a reclaim of about 351-352.
- **MSFT.** Positive Tauric view, but the technicals are broken: RSI 27, MACD falling, and the 12-04 close of 450 sits on the 200d at 445.56. Wait for it to stabilize above the 200d. A close below 445 opens up air pocket risk.
- **DASH, IWM, XLE, XLF.** All neutral, with no trend or below the 50d.
- **NVDA, XLK, QQQ, SPY.** All weak, in a risk-off tape.
