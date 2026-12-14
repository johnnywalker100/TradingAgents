# 02 — Tauric coverage sweep: XLE, XLV, NVDA, MSFT, AAPL (2026-12-14)

Written about 09:45 ET on Monday 2026-12-14. Research only: no orders were placed and no Robinhood tools were called.

**Sources and method**
- **Tauric `get_security_research`:** all five reports have `data_session` 2026-12-11, `prepared_for` 2026-12-14, and were generated between 09:27Z and 10:20Z on 12-14. They are current for today's session and carry no stale flag. The **stance is Tauric's 12-month opinion**: "neutral" means a −10% to +10% total-return band. It is not a swing signal.
- **Tauric `get_security_thesis`:** the revision date is shown per symbol. The XLE and XLV theses are older (11-18 and 12-02).
- **Tauric `get_security_technicals`:** `through` 2026-12-11, split- and dividend-adjusted, with 501 bars and no missing sessions. The RSI, MACD, ADX and ATR values in the tables come from here. I assume RSI is 14-period and ATR is 14-period (`atr`); `atr_5` is the 5-period value.
- **Tauric `list_security_history` (1d):** `freshness.stale` is false and the data runs through 2026-12-11. SPY page 1 already runs from 2026-07-23 to 12-11. Each other symbol was pulled from 2026-09-14 to 12-11 (64 bars). That covers the 63-session lookback, so I did **not** pull a second page or the full 6 months. Swing points are taken from this window only.
- **Computed by me (python, from Tauric closes):**
  - SMA20 = mean of the last 20 closes. It matches Tauric `bb_middle` for all five symbols.
  - 1m return = close 12-11 vs close 2026-11-11 (21 sessions).
  - 3m return = close 12-11 vs close 2026-09-14 (63 sessions).
  - RS = symbol return minus SPY return over the same window. SPY: 1m **−7.17%** (759.81 → 705.36), 3m **−7.07%** (758.995 → 705.36).
- **Credits:** 26 Tauric data calls in total (5 research, 5 thesis, 5 calendar, 5 technicals, 6 history). There were also 7 history calls rejected with `rate_limit_exceeded`; those returned no data.

## Summary
| Symbol | Tauric stance (12-mo) | Close 12-11 | vs SMA50 | vs SMA200 | RSI | ADX | RS vs SPY 1m / 3m | Next earnings | Swing read |
|---|---|---:|---:|---:|---:|---:|---:|---|---|
| XLE | neutral | 58.82 | −8.6% | −1.7% | 32.3 | 17.5 | −0.0 / −1.2 pp | n/a (ETF) | None; bearish tilt, broke 200d |
| XLV | neutral | 179.46 | −0.5% | +10.8% | 43.6 | 11.3 | +2.1 / +14.5 pp | n/a (ETF) | Watch for a pullback long at 176.7–177.3; not triggered |
| NVDA | neutral (wide −30%/+80%) | 127.53 | −30.9% | −36.1% | 32.6 | 44.9 | −19.3 / −32.4 pp | 2027-02-24 | No long; puts on a rally fail, binary event 12-17 |
| MSFT | neutral | 439.91 | −13.8% | −1.6% | 31.9 | 34.2 | −8.3 / −5.7 pp | 2027-01-27 | No long; downtrend, lost 200d |
| AAPL | neutral | 338.65 | −2.1% | +9.8% | 40.6 | 14.9 | +2.5 / +8.8 pp | 2027-01-28 | Watch only; long if it reclaims ~346–347 |

**Constructive 1–4 week long setups** (needs a supportive Tauric view, constructive technicals, and no earnings in 5 trading days): **none qualify today.**
- All five Tauric stances are neutral.
- None of the five is above both its 50d and 200d.
- XLV and AAPL are the closest. Both have positive RS, are above their 200d, and have no near-term earnings. Both have a bearish MACD cross and are below their 50d, so they are watch-list names, not entries.

---

## XLE — Energy Select Sector SPDR
**Tauric stance: neutral.** Research report: data_session 2026-12-11, prepared_for 2026-12-14, generated 2026-12-14T10:16Z, not stale. Inputs: technicals, news and macro were read; filings, financials, analyst and insider data are absent for this ETF.
**Thesis revision:** rv_82e08fe9, generated **2026-11-18**. It is 26 days old, and its catalysts (Q3 energy earnings) have already passed, so treat it as stale context.

**Key drivers** (Tauric thesis, 2026-11-18):
- XLE was up 55.4% YTD and +29% since 06-30 (aol.com, 2026-10-23).
- S&P energy EPS is projected +127.6% y/y (FactSet via aol.com, 2026-10-23).
- Expense ratio 0.08%. Trailing dividend yield 2.59% of the 12-11 close (Tauric report, market data 2026-12-11).
- Gas-fired data-center power demand (thesis narrative, 2026-11-18). XOM is evaluating Venezuela (news, 2026-11-17).

**Key risks:**
- **Crude.** WTI fell ~15% over 3 days in early November on Iran de-escalation bets (aol.com, 2026-11-04). WTI is 77.67 today (Tauric cross_asset via 01-market.md, 2026-12-14).
- **EIA.** The EIA sees crude averaging around $80 in 2027 (fool.com, 2026-11-13).
- **Positioning.** Put-heavy option flow: 57% of volume in puts at 3× the average (CNBC, 2026-11-04).
- **Concentration.** XOM and CVX are more than 40% of the fund.

**Catalysts:** none dated in the thesis. Inferred: OPEC/crude headlines and Iran diplomacy.

**Next earnings / ex-div:**
- Earnings: n/a (ETF).
- Ex-div: Tauric calendar returned no dividend record (`dividends: []`).
- The historical pattern is a quarterly ex-date on the third or fourth Monday of the quarter-end month: 2025-12-22, 2026-03-23, 06-22, 09-21 (Tauric report). **Inference: the next ex-div is likely about 2026-12-21, about $0.38. Not confirmed.**

| Metric | Value | Source / date |
|---|---:|---|
| Close | 58.82 | Tauric history 2026-12-11 (60.1M shares, about 2× the prior day) |
| SMA20 | 62.04 (−5.2%) | computed from Tauric closes |
| SMA50 | 64.37 (−8.6%) | Tauric technicals 2026-12-11 |
| SMA200 | 59.82 (−1.7%) | Tauric technicals 2026-12-11 |
| RSI | 32.3 | Tauric technicals 2026-12-11 |
| MACD / signal | −0.725 / −0.659 (below signal) | Tauric technicals 2026-12-11 |
| ADX | 17.5 (no trend) | Tauric technicals 2026-12-11 |
| ATR14 / ATR5 | 1.40 (2.4%) / 1.48 | Tauric technicals 2026-12-11 |
| Other | close below BB lower 59.05; z75 −2.06; CCI −169 | Tauric technicals 2026-12-11 |
| 1m / 3m return | −7.18% / −8.31% | computed (11-11: 63.37; 09-14: 64.15) |
| RS vs SPY 1m / 3m | −0.01 / −1.24 pp | computed |
| Support | 58.745 (12-11 low). No lower swing low in the 3-month window; the 52w closing low of 42.60 (2025-12-16) is far below. | Tauric history |
| Resistance | 59.55–59.82 (11-24 swing low 59.55 plus SMA200), then 64.24 (12-02 high) and 64.97 (11-13 high) | Tauric history / technicals |

**Swing read:** no long setup.
- Price broke the 11-23/11-24 swing low (59.55) and the 200d on double volume. It is oversold (RSI 32, below the lower band), but there is no trend (ADX 17) and no base.
- A put or short only makes sense on a failed retest of 59.6–59.8. Otherwise stand aside.

## XLV — Health Care Select Sector SPDR
**Tauric stance: neutral.** Research report: data_session 2026-12-11, prepared_for 2026-12-14, generated 2026-12-14T10:19Z, not stale. Fundamentals, analyst and insider data are absent for this ETF.
**Thesis revision:** rv_810fd9fa, generated **2026-12-02**.

**Key drivers** (Tauric thesis, 2026-12-02):
- Up 19% YTD, roughly 3× the S&P 500, on rotation out of AI and tech (news, 2026-11-30).
- 30-day volatility 22.7% vs the S&P's 26.6% (news thesis, 2026-12-02).
- LLY, JNJ, ABBV and MRK are each up 31–34% YTD (2026-12-02).
- Named a bear-market defensive holding (news, 2026-12-12). Down only ~6% while the Nasdaq corrected ~18% (news, 2026-12-13).

**Key risks:**
- **Valuation.** Forward P/E a little over 22, above long-term norms (thesis r1).
- **Payer regulation.** The Break Up Big Medicine Act (Warren/Hawley) and the CMS "CRUSH" Medicare Advantage rule (thesis r3/r4, 2026-11-16/17).
- **UNH.** UNH has lost 935k MA members (r6).
- **Concentration.** LLY is 16.8% of the fund; the top 5 are ~44.5% (2026-11-30).

**Catalysts:** all past (UNH Q3 on 10-13, CVS split on 11-04, CMS CRUSH on 11-16). Open policy question: Democratic Congress healthcare agenda.

**Next earnings / ex-div:**
- Earnings: n/a.
- Ex-div: Tauric calendar returned no dividend record.
- Pattern: 2025-12-22, 2026-03-23, 06-22, 09-21 (Tauric report). **Inference: likely about 2026-12-21, about $0.64. Not confirmed.**

| Metric | Value | Source / date |
|---|---:|---|
| Close | 179.46 | Tauric history 2026-12-11 |
| SMA20 | 182.95 (−1.9%) | computed |
| SMA50 | 180.42 (−0.5%) | Tauric technicals 2026-12-11 |
| SMA200 | 161.96 (+10.8%) | Tauric technicals 2026-12-11 |
| RSI | 43.6 | Tauric technicals 2026-12-11 |
| MACD / signal | 0.139 / 0.743 (below signal, falling) | Tauric technicals 2026-12-11 |
| ADX | 11.3 (no trend) | Tauric technicals 2026-12-11 |
| ATR14 / ATR5 | 3.24 (1.8%) / 3.00 | Tauric technicals 2026-12-11 |
| Ichimoku cloud | 177.35–180.67 (price inside the cloud) | Tauric technicals 2026-12-11 |
| 1m / 3m return | −5.02% / +7.39% | computed (11-11: 188.95; 09-14: 167.11) |
| RS vs SPY 1m / 3m | +2.14 / +14.46 pp | computed |
| Support | 176.71 (11-20 swing low), then 175.27 (10-19 low) | Tauric history |
| Resistance | 180.42 (SMA50), 186.20–186.54 (12-04/12-07 highs), 189.66 (11-04 closing high), 192.32 (11-05 high) | Tauric history / technicals |

**Swing read:** watch only.
- The trend is intact above the 200d and relative strength is the best in this group, but momentum is fading: the MACD has crossed bearish and ADX is 11.
- XLV is lagging today at −0.56% (01-market.md, 14:35Z) as risk-on rotation returns.
- A constructive long would be a hold of 176.7–177.3 (the 11-20 low and the cloud bottom) followed by a reclaim of 180.4. The stop would sit below 176 (about 1 ATR). Not triggered.

## NVDA — NVIDIA
**Tauric stance: neutral, with an explicitly wide −30% to +80% 12-month range.** Research report: data_session 2026-12-11, prepared_for 2026-12-14, generated 2026-12-14T09:27Z, not stale. All seven input sources were read.
**Thesis revision:** rv_cac4909f, generated 2026-12-14T08:35Z.
Note: the research report is about 63k characters. I read its section headings, section conclusions, the full Conclusion section and the technical lines, not every paragraph.

**Key drivers** (thesis, 2026-12-14):
- FQ3 FY27 revenue $115.8B (+103% y/y); data center $107.6B; EPS $2.70.
- FQ4 guide $127.4–132.6B vs $125.25B consensus. FY28 growth outlook ~75%.
- TTM P/E ~13.7x, TTM FCF $148.8B (Tauric report).
- Huang was reinstated on 11-23 (+31.5% that day). Supply-chain capacity expansions announced.

**Key risks:**
- The late 10-Q (filed 12-09) discloses material weaknesses. It says Taiwan export-control fines are "reasonably possible and could be material".
- SEC, DOJ, Commerce and state investigations.
- DOJ indictment over $2.5B of B200/H200 servers diverted to China (12-08).
- No China data-center revenue is forecast.
- S&P has the AA rating on CreditWatch negative (90 days).
- Class action and Delaware fiduciary suit.
- Huang said "I do not recall" 138 times at the House Intel hearing (thesis).

**Catalysts:**
- **2026-12-17: Lutnick testifies to Senate Banking on NVDA China sales** (thesis, upcoming).
- S&P CreditWatch resolution, within 90 days.
- Earnings 2027-02-24.

**Next earnings / ex-div:** earnings **2027-02-24** (EPS est 2.87, revenue est $130.3B). Last ex-div 2026-12-02, $0.25 (Tauric calendar).

| Metric | Value | Source / date |
|---|---:|---|
| Close | 127.53 | Tauric history 2026-12-11 (269.6M shares) |
| SMA20 | 145.56 (−12.4%) | computed |
| SMA50 | 184.58 (−30.9%) | Tauric technicals 2026-12-11 |
| SMA200 | 199.70 (−36.1%); 50d < 200d | Tauric technicals 2026-12-11 |
| RSI | 32.6 | Tauric technicals 2026-12-11 |
| MACD / signal | −15.09 / −14.78 (below signal) | Tauric technicals 2026-12-11 |
| ADX | 44.9 (strong downtrend) | Tauric technicals 2026-12-11 |
| ATR14 / ATR5 | 10.07 (7.9%) / 8.06 | Tauric technicals 2026-12-11 |
| 1m / 3m return | −26.48% / −39.45% | computed (11-11: 173.45; 09-14: 210.62) |
| RS vs SPY 1m / 3m | −19.31 / −32.38 pp | computed |
| Support | 123.88 (12-11 low), 124.30 (11-20 low; 52w closing low 125.33 on 11-20 per Tauric report) | Tauric history / research |
| Resistance | 134.39 (12-09 high), 137 (EMA10), 141.18 (12-04 high), 159.72 (12-01 high), 172.6 (EMA50) | Tauric history / technicals |

**Swing read:** no long setup.
- The trend is strongly down (ADX 45, below every MA) and price is retesting the 11-20 low at 124. The 12-17 event is binary.
- A put or bear-spread setup exists only on a failed rally into 134–141, and should be sized for 8% daily ATR.
- A long would need a reclaim of about 141 after the 12-17 testimony. A short at the low, into a double-bottom attempt, is poor risk/reward.

## MSFT — Microsoft
**Tauric stance: neutral** ("straddles the neutral boundary"). Research report: data_session 2026-12-11, prepared_for 2026-12-14, generated 2026-12-14T09:32Z, not stale. All seven input sources were read.
**Thesis revision:** rv_26083862, generated 2026-12-14T08:33Z.
Note: the research report is about 51 KB. I read its section headings, section conclusions, the full Conclusion section and the technical lines.

**Key drivers** (thesis, 2026-12-14):
- FQ1 FY27 revenue $92.3B (+19%); Azure +48% to $33.2B; commercial RPO $677B (+73%); net income +32%.
- $1B Anthropic placement plus a $47–49B Anthropic cloud commitment through 2033.
- Intel Xeon/EMIB deal. Possible AI "national champion" designation. Snowflake's multi-billion Azure commitment.
- Sell-side: consensus Strong Buy, no Sells, median target 43% above the close (Tauric report, analyst inputs).

**Key risks:**
- Two major outages in six weeks: 11-12/13, about $500M lost revenue, and the 12-10/11 IIS zero-day plus outage per the run context.
- EU DMA gatekeeper designation for Azure (12-08; compliance due 2027-06-08).
- U.S. scrutiny of Chinese access to AI chips via cloud.
- FCF fell ~27% y/y to $18.6B on capex; December-quarter capex is expected above $50B. FCF yield 1.84% vs the 10Y at 4.93% (Tauric report).
- The Fed's Financial Stability Report flagged more than $1T of unstarted data-center leases.
- Green-card program suspension.

**Catalysts:**
- 2027-01-12: EU Data Act egress-fee ban.
- 2027-01-27: earnings.
- 2027-06-08: DMA compliance deadline.
- Tauric names a third outage as the trigger for a downgrade to negative.

**Next earnings / ex-div:** earnings **2027-01-27** (EPS est 4.85, revenue est $96.7B). Next ex-div 2027-02-18, amount not yet set (Tauric calendar).

| Metric | Value | Source / date |
|---|---:|---|
| Close | 439.91 | Tauric history 2026-12-11 |
| SMA20 | 481.89 (−8.7%) | computed |
| SMA50 | 510.34 (−13.8%) | Tauric technicals 2026-12-11 |
| SMA200 | 447.12 (−1.6%) | Tauric technicals 2026-12-11 |
| RSI | 31.9 | Tauric technicals 2026-12-11 |
| MACD / signal | −18.12 / −14.34 (below signal, histogram −3.78) | Tauric technicals 2026-12-11 |
| ADX | 34.2 (trending down) | Tauric technicals 2026-12-11 |
| ATR14 / ATR5 | 15.93 (3.6%) / 15.94 | Tauric technicals 2026-12-11 |
| Other | MFI 25.6; z75 −2.79; BB lower 434.33 | Tauric technicals 2026-12-11 |
| 1m / 3m return | −15.42% / −12.79% | computed (11-11: 520.13; 09-14: 504.44) |
| RS vs SPY 1m / 3m | −8.26 / −5.73 pp | computed |
| Support | 435.70 (12-11 low), 434.3 (BB lower). No swing low below that in the 3-month window; the 52w closing low is 351.49 (06-25, Tauric report). | Tauric history / research |
| Resistance | 446.13–447.12 (12-04 low plus SMA200), 477.83 (12-08 high), 481.9 (SMA20) | Tauric history / technicals |

**Swing read:** no long setup.
- Price closed below the 200d for two sessions after a −20.7% drawdown from the 554.73 high on 11-04 (Tauric report). ADX is 34 and the MACD histogram is still widening negative.
- It is oversold (RSI 32, z −2.8). A long needs a reclaim of 447 and then 478, which is not there.
- A put or bear setup works on a failed retest of 446–447, with a stop above about 463 (1 ATR).

## AAPL — Apple
**Tauric stance: neutral.** Research report: data_session 2026-12-11, prepared_for 2026-12-14, generated 2026-12-14T09:29Z, not stale. All seven input sources were read.
**Thesis revision:** rv_e79b62f6, generated 2026-12-14T08:20Z.

**Key drivers** (thesis, 2026-12-14):
- FY26 revenue $478.8B (+15.1%), diluted EPS $8.98 (+20.4%), FCF $136B.
- Services hit a record $31.57B in the September quarter and is more than 40% of gross profit.
- $2.2B of tariff refunds added ~2 pp of gross margin.
- Foldable iPhone Duo is fully stocked.
- Buybacks of $86.4B, covered 1.33× by FCF.

**Key risks:**
- Memory-cost squeeze: GM fell from 50.1% to 47.9%, and the December-quarter guide is 45–46%.
- The 2027 iPhone shipment goal was cut 5.6% to 220M.
- About 40× P/E vs a 5-year median of ~31; FCF yield 2.76% vs the 10Y at 4.93%.
- BofA names it among the "cloud 9 havens" crowded trades (12-11).
- OpenAI trade-secrets fight.
- Supreme Court App Store contempt case.
- Insiders: 37 sales and 0 buys in 90 days, $169.6M (Tauric report).

**Catalysts:**
- **2026-12-18:** Apple's answer to OpenAI's counterclaims is due.
- **2027-01-11:** Supreme Court oral argument.
- **2027-01-28:** earnings.

**Next earnings / ex-div:** earnings **2027-01-28** (EPS est 2.92, revenue est $156.6B). Last ex-div 2026-11-12, $0.27 (Tauric calendar).

| Metric | Value | Source / date |
|---|---:|---|
| Close | 338.65 | Tauric history 2026-12-11 |
| SMA20 | 350.36 (−3.3%) | computed |
| SMA50 | 345.82 (−2.1%) | Tauric technicals 2026-12-11 |
| SMA200 | 308.55 (+9.8%) | Tauric technicals 2026-12-11 |
| RSI | 40.6 | Tauric technicals 2026-12-11 |
| MACD / signal | −0.226 / 1.400 (below signal, crossed bearish) | Tauric technicals 2026-12-11 |
| ADX | 14.9 (no trend) | Tauric technicals 2026-12-11 |
| ATR14 / ATR5 | 7.35 (2.2%) / 6.85 | Tauric technicals 2026-12-11 |
| Other | CCI −205; close below BB lower 340.09; Ichimoku cloud 331.10–339.66 (sitting on the cloud top) | Tauric technicals 2026-12-11 |
| 1m / 3m return | −4.70% / +1.75% | computed (11-11: 355.36; 09-14: 332.83) |
| RS vs SPY 1m / 3m | +2.46 / +8.82 pp | computed |
| Support | 338.17 (12-11 low), about 331 (cloud bottom), 325.08 (11-03 swing low) | Tauric history / technicals |
| Resistance | 340.56 (11-20 swing low, now overhead), 345.8–347.4 (SMA50 / EMA10), 354.70 (12-08 high), 359.5–360.8 (11-27 / 11-13 highs; 358.54 closing high) | Tauric history / technicals |

**Swing read:** watch only.
- Relative strength is positive and the long-term trend is intact above the 200d. But price lost the 11-20 swing low (340.56) on the close, and the MACD crossed bearish.
- The 12-18 legal deadline is minor. Earnings are more than 5 weeks out.
- A long would need a reclaim of about 346–347 (50d / EMA10), targeting 354.7, with a stop below 331 (about 2 ATR). Until then, none.

---
*All stances are Tauric AI's opinions. Dividend dates for XLE and XLV are inferred from history because Tauric's calendar returned none. "pp" means percentage points.*
