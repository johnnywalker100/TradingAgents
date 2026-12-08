# 02 - Tauric coverage sweep: ETFs (SPY, QQQ, IWM, XLK, XLF, XLE, XLV)

Prepared 2026-12-08 (New York), paper-mode research only. No orders placed or simulated here.

## Sources and dates

All data comes from the Tauric MCP and was pulled on 2026-12-08:
- `get_security_research`: a Tauric AI daily report per symbol. For all 7 symbols, data_session = 2026-12-07, prepared_for = 2026-12-08, and the reports were generated between 10:32 and 10:40 UTC. The report payload has no `freshness.stale` field. Its `freshness.through` = 2026-12-07 for all 7, and that is the latest completed session, so the reports are current, not stale.
- `get_security_thesis`: the Tauric AI thesis. Each thesis has a different generation date, shown in the table. The XLE thesis is older (2026-11-18), and its catalysts are stale (Q3 earnings have already happened).
- `get_security_technicals`: values are adjusted and run through 2026-12-07 (settled through 2026-12-04, with 12-07 unsettled). There is no `sma_20` field, so **SMA20 = `bb_middle`** (the 20-session Bollinger middle band). SMA50 = `sma_50` and SMA200 = `sma_200`.
- `get_security_history`: 1d bars from 2026-06-08 to 2026-12-07, split/dividend adjusted. `freshness.stale` = false and `coverage.complete` = true for all 7. The 12-07 bar has status "unsettled".
- `get_security_calendar`: `earnings` is null and `dividends` is [] for all 7 (ETFs), so next earnings = n/a.
- Returns are my own calculations from the history closes. 1m = close 2026-12-07 vs close 2026-11-06. 3m = close 2026-12-07 vs close 2026-09-04. RS vs SPY = the ETF's 1m return minus SPY's 1m return (-1.92%).
- Stances are **Tauric's opinion** (a 12-month total-return view). They are not our recommendation.
- No raw JSON was saved. All responses came back inline rather than as saved files, so there was nothing to copy into `raw/`.

## Tauric stance and thesis table

| Symbol | Tauric stance (12m, Tauric's opinion) | Report data_session / prepared_for; thesis date | Key drivers (Tauric) | Key risks (Tauric) | Catalysts (thesis) | Next earnings | One-line read (1-4 wk) |
|---|---|---|---|---|---|---|---|
| SPY | **neutral** | 2026-12-07 / 2026-12-08; thesis 2026-12-08 | Fwd P/E 19, the lowest since end-2023; Q3 GDP 4.3%; 11-23 +4.73% day (2nd-biggest point gain); VIX-spike base rate +4.2% median at 3m (Bespoke) | CAPE 40, Buffett indicator ~250%; NVDA 7.58% weight; core PCE 3.3% points to a Dec hike; Section 301 tariffs on 16 economies; rally called "mechanical"/short-covering | Fed 12-09 (futures: +25bp to 4.00-4.25%); Nov CPI 12-10; possible shutdown 12-12 | n/a (ETF) | Below the 50/200 SMAs and the 20d mid; bounce stalled at ~741. No long until it reclaims ~733-741 after the Fed/CPI |
| QQQ | **positive** (>+10% 12m) | 2026-12-07 / 2026-12-08; thesis 2026-12-07 | Fwd P/E 17.5, the lowest since 2016; projected EPS growth +26% in 2027; $19.0B record Nov inflow; Anthropic joins the Nasdaq-100 on 12-21 | Short interest 11% of shares; chips were ~12 of the 14-pt drawdown; NVDA reporting-control material weakness; Waller has floated a 50bp hike; 10y ~5% | Fed 12-09; SpaceX lockup 12-08 (~797.6M shares); Anthropic NDX add 12-21; NVDA 10-Q due ~12-09 | n/a | Supportive 12m view, but the price is below every MA and has rolled over from 675. Wait for a Fed/CPI outcome and a reclaim of ~660 (20d) |
| IWM | **neutral** | 2026-12-07 / 2026-12-08; thesis 2026-12-01 | Rotation away from AI toward small/value; AB sees R2K EPS > S&P EPS through 2027; JPM SMID alpha | 94% odds of a Dec hike priced; Tudor $8.75B IWM puts; China tariffs could reach 40%; SMA50 < SMA200 | Fed Dec decision (undated in the thesis); 23/5 trading 12-06 | n/a | Range-bound at 270-278 below a falling 200d. Not a swing long |
| XLK | **neutral** | 2026-12-07 / 2026-12-08; thesis 2026-12-04 | Fwd P/E just above 20 (a "reset"); history of new highs 2-7 months after 6% drops (except 2000); 0.08% ER | Two >6% one-day IT drops in Nov (7.3%, 7.1%); NVDA on CreditWatch Negative, governance/probes; 25% off the Oct-6 peak; defensive rotation | Fed Dec decision; NVDA earnings call (undated) | n/a | Weakest of the group (RS -2.6pp, -16% over 3m). Avoid |
| XLF | **neutral** | 2026-12-07 / 2026-12-08; thesis 2026-12-03 | Insurers benefit from higher rates (XLF ~+10% vs the 2025 close); Dow +3% after the Democratic sweep | Tepid loan demand; 83% of bank execs expect the same or a worse economy; tech-volatility spillover | none listed in the thesis | n/a | Above the 50/200 but MACD is below signal and ADX is 4.6 (no trend). Chop of 55.3-57.6. Neutral |
| XLE | **neutral** | 2026-12-07 / 2026-12-08; thesis 2026-11-18 (older) | S&P energy EPS +127.6% y/y (FactSet); XOM/CVX/OXY Q3 beats expected; 2.44% yield | EIA sees crude ~$80 in 2027; Iran de-escalation; Fed hike / 10y >5%; XOM+CVX >40% of assets; put-heavy options | Q3 earnings (past/stale); EIA 2027 forecast (undated) | n/a | Best 1m RS (+3.3pp) and a bounce off 59.55, but below the 50d (64.41) and a flat MACD. Only a tactical watch above ~64.4 |
| XLV | **neutral** | 2026-12-07 / 2026-12-08; thesis 2026-12-02 | +19% YTD on defensive rotation; volatility 22.7% vs S&P 26.6%; LLY/JNJ/ABBV/MRK +31-34% YTD | Fwd P/E a little over 22 (rich); Break Up Big Medicine Act (UNH); CMS CRUSH rule on Medicare Advantage; top-5 holdings ~44.5% | Past only (UNH Q3 10-13; CVS split 11-04; CRUSH 11-16) | n/a | Strongest trend (above all MAs, +8.5% over 3m, RS +2.2pp) but MACD is just below signal and it sits 2.3% under the high. Best relative candidate, but Tauric is neutral |

## Technicals table

Source: Tauric `get_security_technicals` through 2026-12-07. Returns, RS and support/resistance come from Tauric `get_security_history` (1d, 2026-06-08 to 2026-12-07).

| Symbol | Last close (date) | SMA20 (`bb_middle`) | SMA50 (`sma_50`) | SMA200 (`sma_200`) | RSI14 | MACD vs signal (hist) | 1m ret | 3m ret | RS vs SPY 1m | Support (swing lows) | Resistance (swing highs) |
|---|---|---|---|---|---|---|---|---|---|---|---|
| SPY | 721.14 (12-07) | 733.38 | 752.89 | 732.61 | 42.0 | -6.85 > -8.20 (+1.35) | -1.92% | -6.14% | 0.00pp | 718.9 (12-07 low); 695.5 (11-25 low); 686.8 (11-20 low) | 741.3 (12-02 high); 752.9 (SMA50); 779.09 (10-06 closing high) |
| QQQ | 644.16 (12-07) | 659.17 | 696.29 | 684.52 | 42.5 | -10.50 > -13.29 (+2.80) | -1.82% | -10.31% | +0.10pp | 641.3 (12-07 low); 631.2 (11-24 low); 606.2-607.7 (11-20/11-25 lows) | 675.5 (12-03 high); 684.5-696.3 (SMA200/50) |
| IWM | 271.44 (12-07) | 273.03 | 275.88 | 279.19 | 46.6 | -0.83 > -1.64 (+0.82) | -0.81% | -8.06% | +1.11pp | 270.9 (12-07 low); 260.8 (11-25 low); 256.3 (11-20 low) | 278.25 (12-04 high); 279.2 (SMA200); 286.2 (11-04 high) |
| XLK | 157.23 (12-07) | 163.59 | 178.51 | 172.07 | 40.4 | -4.62 > -5.46 (+0.85) | -4.56% | -15.95% | -2.63pp | 156.1 (12-07 low); 148.1-148.4 (11-20/11-25 lows) | 168.36 (12-03 high); 172.1 (SMA200) |
| XLF | 56.25 (12-07) | 56.96 | 56.06 | 53.97 | 47.0 | -0.019 < 0.062 (-0.080) | -1.59% | -2.84% | +0.33pp | 55.3 (11-25 low); 54.43 (11-20 low) | 57.56 (12-02 high); 59.20 (11-04 closing high) |
| XLE | 62.49 (12-07) | 62.33 | 64.41 | 59.67 | 46.8 | -0.56 > -0.81 (+0.25) | +1.41% | -1.87% | +3.34pp | 62.3 (12-04 low); 59.55 (11-24 low) | 64.24 (12-02 high); 64.41 (SMA50); 70.02 (10-30 closing high) |
| XLV | 185.34 (12-07) | 184.25 | 179.39 | 161.44 | 55.6 | 0.891 < 1.054 (-0.163) | +0.29% | +8.52% | +2.22pp | 180.56 (12-01 low); 176.7 (11-20 low) | 186.54 (12-07 high); 189.66 (11-04 closing high); 192.32 (11-05 intraday high) |

Other notes from the same technicals call: ADX is SPY 29.6 (trending down), QQQ 20.2, IWM 19.0, XLK 22.8, XLF 4.6, XLE 13.3 and XLV 17.0. Price vs the Ichimoku cloud: SPY, QQQ, IWM, XLK and XLE are below the cloud, XLF is just above it (cloud top 55.60) and XLV is above it (cloud top 177.54).

**Constructive 1-4 week long setup** (a supportive Tauric view plus trend and momentum):
- **None qualifies cleanly.**
- QQQ is the only ETF where Tauric's view is positive, but it trades below its 20/50/200 SMAs and below the cloud. It fell for two sessions from 672 to 644 ahead of the 12-09 Fed decision.
- XLV has the best trend: above every MA, above the cloud, strong over 3m and a positive RS. But Tauric is only neutral on it, and its MACD has just crossed below signal.
- XLE has the best 1m RS but stays below its 50d.
- For QQQ, a possible after-event trigger would be a close back above ~660 (its 20d) after the Fed/CPI.
- For XLV, a possible trigger would be a pullback that holds 180.5-184 (its 20d/12-01 low) with MACD turning back up.

## Index report macro notes (from the Tauric SPY/QQQ/IWM research reports, data_session 2026-12-07)

**Macro and policy**
- Q3 2026 real GDP was +4.3% (2026-Q3). Unemployment was 4.0% (2026-11). Initial claims were 181k (week ending 11-28). The Sahm rule reading was -0.03 (2026-11).
- Core PCE was 3.3% y/y and headline 3.8% (Oct, published 11-25/11-29). Breakevens were 5y 2.11% and 10y 2.12% (12-07).
- Yields: 10y 5.01%, 30y 5.37%, 2y 4.79% (all 12-04). The 10y-2y spread was +0.22% (12-07). Effective fed funds was 3.88% (Nov average).
- Financial conditions: NFCI -0.407 (looser than average) and STLFSI -0.143 (week ending 11-27). The HY OAS was 3.55% (12-04, per the XLF report).
- The **Fed decides on 12-09**. Futures price a +25bp hike to 4.00-4.25%, followed by two more hikes by June 2027 (aol.com, 12-05). The IWM report cites 94% odds of a December hike (zerohedge, 11-29). Waller has floated 50bp (11-18).
- **Nov CPI is out 12-10. Federal funding expires 12-11**, so a shutdown is possible from 12-12.
- Section 301 tariffs on China, the EU and 14 others are being prepared (11-25). China tariffs could reach 40% (11-29).

**Flows and positioning**
- US ETFs took in $54.1B in one week (11-13), mostly large-cap. SPY had the category's largest outflow at -$6.9B.
- QQQ took in a record $19.0B between 11-02 and 11-25.
- QQQ short interest is 11% of shares. Elliott holds $4B in NDX puts and Tudor holds $8.75B in IWM puts.
- SPY put/call ratio was 1.5 on 11-18, the highest since April.
- Bridgewater cut SPY in Q3. Burry says he is "temporarily almost entirely long" (11-26).

**Sentiment**
- VIX was 23.26 on 12-07, down from a 27.7 peak (11-18). UMich sentiment was 51.5 (Nov).
- On 11-23 the S&P posted +4.73%, its second-biggest point gain ever. Strategists call the rally "mechanical" short-covering (SPY thesis).
- Bespoke base rate after 19 VIX spikes: median +4.2% at 3m and +4.8% at 6m.

**Catalysts**
- NVDA: the CEO was reinstated on 11-23. There are material weaknesses in reporting controls, and the 10-Q is delayed about 5 days from 12-04, so it is due around 12-09. The SPY weight is 7.58%.
- The SpaceX lockup expires 12-08 (~797.6M shares; ~2.7% QQQ weight per the QQQ thesis).
- Anthropic joins the Nasdaq-100 at the open on 12-21.
- 23/5 overnight trading launched on 12-07.
- Fwd P/E: SPY 19, QQQ 17.5, XLK ~20, XLV ~22.
