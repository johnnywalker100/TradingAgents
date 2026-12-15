# 02 - ETF sweep (Tauric coverage), 2026-12-15

Research only. No orders placed and no Robinhood tools called.

**Sources.** Tauric `get_security_research`, `get_security_thesis`, `get_security_technicals` and `list_security_history` (1d bars, 2026-06-15 to 2026-12-14, 127 bars each, 2 pages). SPY research was not re-fetched: the main session already saved it (stance neutral, data_session 2026-12-14). Raw JSON is in `raw/<SYM>-<tool>.json`.

**How the numbers were made**
- RSI(14), MACD, ADX, SMA50, SMA200, Bollinger bands, z-score and ATR are Tauric technicals through 2026-12-14.
- SMA20, 20-day and 5-day returns, relative strength vs SPY, and support/resistance levels were computed with python3 from the Tauric daily bars.
- Support and resistance are 5-bar swing pivots in the 6-month window.
- The 2026-12-14 bar is marked `unsettled` by Tauric (session complete, not yet settled).

**About Tauric's stance.** It is Tauric's 12-month total-return opinion (positive means more than +10%, neutral means -10% to +10%). It is not a 1-4 week signal.

## Summary table

| Sym | Tauric stance (12-mo) | Report data_session | Key drivers (Tauric thesis) | Key risks (Tauric thesis) | Upcoming catalysts (thesis) | Next earnings | One-line read (1-4 wk) |
|---|---|---|---|---|---|---|---|
| SPY | neutral (main-session report) | 2026-12-14 | Forward P/E about 19, lowest since end-2023; GS/UBS see S&P 8,200-8,700 by late 2027; distributions up about 6% y/y | Fed hiked to 4.00-4.25% with more hikes priced; CAPE about 40; NVDA about 8% weight; Section 301 tariffs on 16 economies | None upcoming. All listed (jobs 12/4, Fed 12/8-9, CPI 12/10) are past | n/a (ETF) | Strong downtrend (ADX 41). At Nov support (686.75-695.45) with z -2.6. Too stretched to short and no base to buy |
| QQQ | neutral | 2026-12-14 | Forward P/E about 17.4, lowest since Mar 2020; record $19.0B Nov inflows; Anthropic joins NDX ($12.7B of index buying) | Short interest 11%; chips drove 12 of 14 points of the drawdown; Fed hike; NVDA control weakness | **Anthropic added to Nasdaq-100 at the open on 2026-12-21** (upcoming); NVDA 10-Q timing undated | n/a (ETF) | Below 50/200-day. Testing 631.66 (12-10 low). MACD histogram just turned positive and ADX is weak at 20.5. Range-bound between 606 and 675 |
| IWM | neutral | 2026-12-14 | Rotation to small caps and value; AB sees R2000 EPS growth beating the S&P; JPM stays overweight SMID | Fed hikes raise floating-rate costs; Tudor $8.75B IWM puts; VIX about 25; China tariffs | None upcoming. G20 (12/14-15) and Oracle earnings (12/14) are past or same-day | n/a (ETF) | Bearish. SMA50 is below SMA200, ADX 30 and MACD negative. The Dec 4 rally failed at 278. Closed on the 260.84 support |
| XLK | neutral | 2026-12-14 | Forward P/E just above 20; history of new highs 2-7 months after 6% drops; 0.08% fee | Two daily drops of 6% or more in November; NVDA governance and CreditWatch; largest defensive rotation in 25 years; Fed | Fed Dec decision (now past); "upcoming" NVDA call without Huang (undated). **Thesis dated 2026-12-10, so catalysts are stale** | n/a (ETF) | Weakest RS (-2.5pp vs SPY over 20 days). 12% below its 50-day. Bounces fail at 162-168. Support is 148.09-148.39 |
| XLF | **positive** | 2026-12-14 | Insurers benefit from higher rates; XLF about +10% vs 2025 close; Nov 4 post-election rally | Tepid bank loan demand; 83% of bank executives expect the same or worse economy; tech volatility | None listed. **Thesis dated 2026-12-03, built on 1 news item, so thin and stale** | n/a (ETF) | Tauric's stance is positive but the tape is weak: RSI 32, MACD negative, close below the lower BB and 0.8% under the 200-day. Testing the 52.81-53.09 floor. Watch only |
| XLE | neutral | 2026-12-14 | Energy EPS +127.6% (FactSet); 55% YTD (as of Oct); data-center gas demand | WTI fell about 15% in 3 days (Nov); EIA sees about $80 crude in 2027; Iran de-escalation; 57% put volume | Only Q3 earnings (already reported) and the EIA 2027 forecast. **Thesis dated 2026-11-18, about 4 weeks stale** | n/a (ETF) | Breakdown. Gapped below its 200-day on 12-11 after failing at the 50-day (64.24, 12-02). RSI 30.8, z -2.2. Next support 56.8-56.9 |
| XLV | neutral | 2026-12-14 | Up 19% YTD; beat IT by about 25pp over 3 months; outperformed in 4 bear markets; lower volatility | Break Up Big Medicine Act (UNH); CMS "CRUSH" Medicare Advantage rule; Democratic Congress; 19x forward P/E | All undated (bill progress, CRUSH details, UNH MA trends) | n/a (ETF) | Only one above its 200-day (+10%) with positive RS (+2.0pp). Pulling back to 176.7-178.4 support with no trend (ADX 11.8). Watch for a hold or reclaim, not a buy yet |

**Freshness and staleness**
- All six fetched research reports have `data_session` 2026-12-14 and `prepared_for` 2026-12-15, generated 2026-12-15 between 10:12 and 10:17Z. The reports are fresh.
- The theses behind three of them are older:
  - XLE: 2026-11-18. Its catalysts are Q3 earnings that are already reported.
  - XLF: 2026-12-03. It has no catalysts and cites 1 news item.
  - XLK: 2026-12-10.
- The SPY thesis (2026-12-14) lists only past catalysts.
- Tauric gives no analyst, insider, filings or financials inputs for any of these ETFs (all `absent`).
- Price history `freshness.stale` is false for all seven.

## Per-symbol technicals

**SPY. Close 697.33 on 2026-12-14, the low of the day.**
- vs moving averages: 3.5% below SMA20 (722.44), 6.7% below SMA50 (747.47) and 4.9% below SMA200 (733.32). SMA50 is still above SMA200.
- Momentum: RSI 34.1. MACD -10.45 vs signal -8.54 (histogram -1.91, bearish and widening). ADX 41.4 (strong trend). z75 -2.59. Close just above the lower Bollinger band (693.72).
- Returns: 20-day -7.56%, 5-day -3.30% (SPY is the RS baseline).
- Recent path: the rebound from the 2026-11-20 low (686.75) failed at 741.32 on 2026-12-02, below the 50-day. A lower high at 727.64 followed on 2026-12-09.
- Support: 695.45 (2026-11-25 low), then 686.75 (2026-11-20 low, the 6-month low).
- Resistance: 727.64 (2026-12-09), then 739.9-741.32 (2026-11-19 and 2026-12-02 highs), then the 200-day at about 733.
- Read: a downtrend that is stretched into support. A break of 686.75 would open a new leg down. A long needs a reclaim of the 20-day (about 722).

**QQQ. Close 631.80 on 2026-12-14.**
- vs moving averages: 2.6% below SMA20 (648.96), 7.9% below SMA50 (686.34) and 7.8% below SMA200 (685.40).
- Momentum: RSI 40.7. MACD -11.52 vs signal -11.61 (histogram +0.09, a marginal bullish cross). ADX 20.5 (weak). z75 -1.76.
- Relative strength vs SPY: 20-day -7.07% (RS +0.49pp); 5-day -1.92% (RS +1.38pp).
- Support: 631.66-631.74 (2026-12-10 and 2026-12-14 lows, tested twice), then 606.23-607.74 (2026-11-20 and 2026-11-25 lows).
- Resistance: 657.43 (2026-12-10 high), then 675.47-676.49 (2026-12-03 and 2026-11-19 highs). The 50/200-day sits near 686.
- Read: a downtrend that is losing force, and slightly better than SPY. Neither a constructive long nor a clean short while it sits on support. The Anthropic add on 12-21 is a known index-flow event.

**IWM. Close 260.92 on 2026-12-14, the low of the day.**
- vs moving averages: 3.2% below SMA20 (269.49), 5.0% below SMA50 (274.55) and 6.6% below SMA200 (279.31). **SMA50 is below SMA200 (death cross).**
- Momentum: RSI 36.2. MACD -2.66 vs signal -1.78 (histogram -0.89). ADX 30.2 (trending). z75 -2.15. PVO +1.49 (rising volume on the decline).
- Relative strength vs SPY: 20-day -5.99% (RS +1.57pp); 5-day -3.88% (RS -0.57pp).
- Recent path: the rally from 256.32 (2026-11-20) peaked at 278.25 on 2026-12-04. That is right in the 277.7-279.9 October pivot zone, below the 200-day, and it failed. Since then: lower highs and five lower closes in six sessions.
- Support: 260.84 (2026-11-25 low, being tested now), then 256.32 (2026-11-20, the 6-month low).
- Resistance: 269.5 (20-day), then 277.7-279.9 (2026-10-21, 2026-12-04 and 2026-10-09 highs, plus the 200-day).
- Read: the cleanest bearish structure in the group.

**XLK. Close 153.19 on 2026-12-14, the low of the day.**
- vs moving averages: 4.2% below SMA20 (159.87), 12.2% below SMA50 (174.54) and 11.2% below SMA200 (172.49).
- Momentum: RSI 38.9. MACD -4.73 vs signal -4.84 (histogram +0.11, a marginal bullish cross). ADX 22.0, falling from 34.7 on 11-30 per the Tauric report. z75 -1.81.
- Relative strength vs SPY: 20-day -10.04% (RS -2.48pp, the worst with XLE); 5-day RS +0.73pp.
- Recent path: the bounce failed at 168.36 on 2026-12-03, below the 20-day, and again at 162.10 on 2026-12-10.
- Support: 148.09-148.39 (2026-11-20 and 2026-11-25 lows).
- Resistance: 162.10 (2026-12-10), then 168.36-169.31 (2026-12-03 and 2026-11-19).
- Read: a downtrend with momentum flattening. Not a long.

**XLF. Close 53.67 on 2026-12-14, the low of the day.**
- vs moving averages: 4.4% below SMA20 (56.13), 4.5% below SMA50 (56.19) and 0.8% below SMA200 (54.08).
- Momentum: RSI 32.4. MACD -0.51 vs signal -0.17 (histogram -0.33, bearish). ADX 15.7 (no trend). Close below the lower Bollinger band (53.91). CCI -203. PVO +2.5 (selling volume rising).
- Relative strength vs SPY: 20-day -8.54% (RS -0.98pp); 5-day RS -1.28pp.
- Recent path: the 2026-11-04 high (59.20 close, 60.04 intraday on 11-05) has given way to a slide. The 12-02 lower high was 57.56.
- Support: 53.01-53.09 (2026-06-18 and 2026-06-26 lows), then 52.81 (2026-10-01, the 6-month low).
- Resistance: 54.08 (200-day), 54.5 (June pivots), 55.65 (2026-10-13), then about 56.2 (20/50-day).
- Read: Tauric's stance is **positive** (12-month, mean reversion plus macro), but the chart has no trend and is weakening. It is a mean-reversion watch only if 52.8 holds and price reclaims the 200-day.

**XLE. Close 58.29 on 2026-12-14.**
- vs moving averages: 5.5% below SMA20 (61.71), 9.3% below SMA50 (64.28) and 2.6% below SMA200 (59.83).
- Momentum: RSI 30.8. MACD -0.96 vs signal -0.72 (histogram -0.24; it was +0.27 on 12-04). ADX 23.3. z75 -2.18. Close just under the lower Bollinger band (58.60).
- Relative strength vs SPY: 20-day -10.27% (RS -2.71pp); 5-day -6.72% (RS -3.42pp, the worst).
- Recent path: the rebound failed at 64.24 on 2026-12-02, exactly at the 50-day. On 2026-12-11 it gapped down 4.8% (61.79 to 58.82) on 60.8M shares and lost the 200-day.
- Support: 56.77-56.91 (late-July and early-August lows), then the 52.31 6-month low (2026-07-01).
- Resistance: 59.34-60.09 (July pivots, overlapping the 200-day at 59.83), then 61.7 (20-day), then 63.4-64.2.
- Read: a fresh breakdown after a failed rally, but already oversold. Tauric's thesis is stale (2026-11-18).

**XLV. Close 178.40 on 2026-12-14.**
- vs moving averages: 2.2% below SMA20 (182.43), 1.3% below SMA50 (180.67) and **10.1% above SMA200 (162.06)**.
- Momentum: RSI 41.6. MACD -0.21 vs signal 0.55 (histogram -0.76, a bearish cross). ADX 11.8 (trendless). z75 +0.23. Close sits on the Ichimoku cloud bottom (178.40) and above the lower Bollinger band (176.37).
- Relative strength vs SPY: 20-day -5.53% (RS +2.03pp, the best in the group); 5-day RS -0.44pp.
- Recent path: lower highs since 192.32 (2026-11-05) and 186.54 (2026-12-07).
- Support: 177.07 (2026-10-28), then 176.71 (2026-11-20), then 175.27 (2026-10-19).
- Resistance: 182.25-182.4 (2026-10-22 pivot and 20-day), then 185.26-186.54.
- Read: the only intact longer-term uptrend, but it is in a pullback with no momentum yet. A constructive trigger would be a hold of 176.7 plus a close back above about 182.4.

## Conclusions

**Constructive 1-4 week long setups: none today.** All seven closed lower on 2026-12-14, five of them at or near the session low. Six of seven are below their 50-day, and SPY has ADX 41 with MACD widening lower.

Watch list for later triggers only:
- **XLV** is the best candidate: above its 200-day, best 20-day RS (+2.0pp) and a defensive-rotation narrative. A long needs a hold of 176.7-177.1 and a reclaim of the 20-day (about 182.4).
- **XLF**: Tauric's stance is positive, but its thesis is stale and thin. It needs 52.8 to hold and a reclaim of the 200-day (54.08).

**long_put candidates (failed rally into resistance in a downtrend)**
1. **IWM (best fit).**
   - Death cross (SMA50 274.55 < SMA200 279.31), ADX 30, MACD negative.
   - The 2026-12-04 rally failed at 278.25, inside the 277.7-279.9 October resistance and under the 200-day.
   - Now closing on the 260.84 support. A break opens 256.32.
   - The Fed's signaled 2027 hikes are the macro headwind Tauric names.
   - Entry note: price is right at support with z -2.15, so a better put entry is a bounce that fails at about 265-269.5 (12-10/12-11 congestion and the 20-day). Invalidation is a close above about 270.
2. **XLE (secondary).**
   - The rally failed exactly at the 50-day (64.24, 2026-12-02), then it gapped below the 200-day on heavy volume (2026-12-11). RS is the worst in the group.
   - Caveats: RSI 30.8 and z -2.18 mean it is oversold, and it is commodity and headline driven (Iran, crude). Tauric's thesis is about 4 weeks stale.
   - Better entry is a retest of 59.3-60.1 (200-day plus July pivots) that fails.
3. **SPY / XLK / QQQ.** All three fit "downtrend plus failed rally": SPY at 741 under its 50-day, XLK at 168 and 162, QQQ at 675. But each is now sitting on its November lows with stretched z-scores, and XLK and QQQ just printed marginal positive MACD crosses. Lower quality as new puts here. Revisit SPY on a failed retest of about 722-728.
