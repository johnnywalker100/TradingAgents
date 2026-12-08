# 02 Coverage sweep, 2026-12-08 (Tue)

Research only (paper mode). Combined from the ETF and stock sweeps below; source files: 02-sweep-etfs.md and 02-sweep-stocks.md. Shortlist: **SHOP** (Tauric positive; above its 20d and 200d, below its 50d; earnings 2027-02-10) and **XLV** (Tauric neutral, strongest ETF trend; MACD just crossed below signal). QQQ (Tauric positive, downtrend) and XLE (relative strength, below its 50d) are on watch only. NVDA's Tauric research call failed with response_too_large, so it rests on its 12-08 thesis.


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


Research only (paper mode). No Robinhood tool was called by this sweep, and no orders were placed, changed or cancelled.

**Sources and dates.** The research reports come from Tauric `get_security_research`. All of them have `data_session 2026-12-07` and `prepared_for 2026-12-08`, and they were generated between 09:47Z and 13:06Z on 12-08. The NVDA report could not be retrieved because it returned `response_too_large` (70,024 bytes), so NVDA relies on its Tauric thesis, revision rv_a4b224d07e1bbbde, generated 2026-12-08 08:30Z. The theses come from Tauric `get_security_thesis`, generated 12-08 between 08:20Z and 08:33Z, except FTNT, which was generated 12-07 at 08:29Z. Earnings dates come from Tauric `get_security_calendar`, refreshed 12-08 between 00:40Z and 04:02Z. The technicals come from Tauric `get_security_technicals`, computed on `split_dividend_adjusted` bars `through 2026-12-07` (settled through 12-04). The daily bars come from Tauric `get_security_history` (1d, `split_dividend_adjusted`, `stale:false`, through 2026-12-07). Intraday prices for 12-08 are Robinhood quotes at 14:45Z as passed in by the main session (NVDA, MSFT, AAPL, SHOP) and Tauric `get_equity_movers` at 14:46Z (CRWD, FTNT). MSFT news comes from Tauric `list_news` for 12-08 from 09:00Z on, with the latest item listed at 14:15Z.

**Stance horizon.** "Tauric stance" is Tauric's own **12-month** opinion. Positive means an expected total return above +10%, and neutral means between -10% and +10%. It is not a swing signal.

**Freshness.** Every report has `data_session 2026-12-07`, which is the latest completed session, so none is stale. The research `freshness` blocks have no `stale` key, only `through 2026-12-07`. Every history response returned `stale:false`.

**Method notes.**
- SMA20 is the Tauric technicals `bb_middle` (the 20-period Bollinger middle). SMA50 and SMA200 are `sma_50` and `sma_200`. RSI14 is `rsi`, and MACD and signal are `macd` and `macd_signal`.
- The 1m return runs from the 2026-11-06 close to the 2026-12-07 close. The 3m return runs from the 2026-09-04 close to the 2026-12-07 close. Both were computed from Tauric history bars. SPY over the same windows was **-1.92% (1m)** and **-6.14% (3m)**: 735.29 to 721.14, and 768.28 to 721.14. RS is the stock's 1m return minus SPY's, in percentage points.
- History for SPY was pulled from 2026-06-08. For the six stocks it was pulled from 2026-09-04 to save context, because every response returns inline. That is still enough for the 3m return, and SMA200 comes from Tauric technicals.
- Raw data: the Tauric tools returned every response inline and saved none to a file, so no full raw JSON files exist. The key fields are saved in `raw/tauric-sweep-extract.json`.

**How movers were picked.** I called `get_equity_movers` for gainers and for active stocks, limit 10, session 2026-12-08, refreshed 14:45Z.
- **Picked:** SHOP, carried over from yesterday's watch (entry plan 146-150). CRWD, up 5.9% on the gainers list. FTNT, up 6.2% on the gainers list. CRWD and FTNT are the largest and most liquid names in today's cybersecurity rally, which also includes OKTA, ZS and FFIV.
- **Skipped:**
  - SAIL (+11.6%): 2025 IPO and the smallest name.
  - CHTR (+9.1%) and CMCSA (+7.4%): cable-sector move with no thesis checked, and outside the brief.
  - FRHC (+8.4%): thin, avg volume 142k.
  - OKTA, FFIV and TEAM: smaller duplicates of the same cybersecurity theme.
  - **ZS:** pending all-stock takeover target of CRWD ($43.9B deal announced 11-23), so its price is M&A-driven.
  - From the active list: NVDA is already covered. ANT (Anthropic) and SPCX (SpaceX) are recent IPOs. SNDK is a 2025 spin-off. T, TSLA, INTC, IREN, GDDY and BAC are not gainers and lack a fresh catalyst.

## 1. Tauric view

| Symbol | Tauric stance (12-mo) | Report data_session / stale? | Key drivers | Key risks | Catalysts (thesis) | Next earnings (calendar) | One-line read |
|---|---|---|---|---|---|---|---|
| NVDA | report not retrievable (too large); the thesis has no stance. Yesterday's report was neutral | thesis 12-08 08:30Z / n/a | FQ3 revenue $115.8B (+103%); FY28 growth guided to ~+75%; Trump backing Huang (12-04) | SEC, CA AG and DOJ probes; S&P CreditWatch negative; China halt; Huang admits smuggling; Blackwell-to-China bills | House Intel classified hearing **12-09**; possible S&P downgrade within 90 days of 11-26 | 2027-02-24 | Broken trend (-30% in 1m), too much headline risk |
| MSFT | **neutral** (it was positive in yesterday's 12-04 report) | 12-07 / no | Azure +48%, RPO $677B (+73%), Copilot consumption +75%, $1B Anthropic stake | ~$170B CY26 capex with FCF down 23-27%; 365 outage; **EU DMA gatekeeper designation of Azure on 12-08**; FCF yield 1.76% vs 10y at 5.01% | VEO deadline 12-09; dividend paid 12-10; FOMC 12-08/09 | 2027-01-27 | Oversold bounce from just above its 200d; no supportive 12-month view any more |
| AAPL | neutral | 12-07 / no | Record FQ4 ($114.5B, EPS $2.10); FCF $136B; relative-strength haven | GM guided to 45-46%; memory costs "unprecedented"; 2027 shipments cut to 220M; ~39x P/E; mean target -0.2% | OpenAI reply due 12-18; SCOTUS 2027-01-11 | 2027-01-28 | Range near highs, weak trend (ADX 10.5) |
| SHOP | **positive** | 12-07 / no (generated 12-08 13:06Z) | Q3 revenue +31.6%, op income +65.6%; BFCM $18.1B (+24%); Q4 guide in the low 30s %; Meta Muse/Shop Pay; mean target $176.78 (+20%) | ~87x P/E and ~65x FCF; BFCM growth slowing; AI agent orders only 0.02% of revenue; data class action | Fed decision 12-09; Q4 print (undated); MS vertical-software 2027 call | 2027-02-10 | Only name with a supportive 12-month view; now trading above the 146-150 plan |
| CRWD | neutral | 12-07 / no | ARR $6.26B (+27%), NNARR +58%; FY27 guide raised; NSA post-quantum advisory (+13.5% on 12-03) | ZS all-stock deal adds ~19% to share count; 168x forward P/E, FCF yield 0.71%; insiders sold $463M in 90d; Burry short intent | ZS deal close H2 FY28; Fiddler/Dreadnode close by 01-31 | 2027-03-02 | Momentum name with a thin 12-month case; the ZS deal is an overhang |
| FTNT | neutral | 12-07 / no (thesis from 12-07) | Q3 revenue +20.5%, op income +28.7%; FY guide raised; NSA/CISA PQC advisory (+25% in 5d to 12-05) | Service revenue guide trimmed; consensus hold with mean target $149 (**-11% vs the 12-07 close**); MFI 77.5 | FortiAIGate SaaS early Q1-27 | 2027-02-04 | Extended news spike above the Street's targets |

**Why MSFT is up ~3% today.** Tauric news for MSFT through 14:15Z on 12-08 has **no company-specific bullish catalyst**. The headlines are:
- Brad Smith's "AI is slipping beyond our control" white paper calling for AI safety law and cloud know-your-customer rules (neutral, medium impact).
- The EU formally designating Azure a DMA gatekeeper on 12-08 (high impact, negative to neutral).
- An agent-interoperability consortium with OpenAI and NVDA.

My inference, which no source confirms, is an oversold rebound. Going into today the stock had its worst week since March 2020 (-8.7% in the week to 12-04). RSI was 32.6 and the 75-day z-score was -2.42, with the close 2.8% above the 200d at 445.88. It also rode the wider AI-security and cybersecurity bid.

## 2. Technicals (Tauric technicals through 2026-12-07 close; returns from Tauric history)

| Symbol | Last close (12-07) | 12-08 intraday (time, source) | SMA20 (bb_middle) | SMA50 | SMA200 | RSI14 | MACD vs signal | 1m / 3m return | RS vs SPY 1m | Support / resistance (from bars) | 1-4 week swing read |
|---|---|---|---|---|---|---|---|---|---|---|---|
| NVDA | 130.87 | 131.43 (14:45Z RH) | 154.09 | 192.54 | 200.93 | 31.9 | -14.22 vs -14.55 (just above, hist +0.33) | -29.8% / -43.0% | -27.8 pp | S 124.3-125.3 (11-20 low/close, 52w low 124.5); R 138.8 (12-04), 150-152 | Below every average; event-driven; no long setup |
| MSFT | 458.57 | 472.28 (14:45Z RH) | 497.00 | 514.82 | 445.88 | 32.6 | -15.69 vs -11.08 (below) | -13.4% / -8.1% | -11.5 pp | S 445.9-446.1 (200d / 12-04 low); R 475-477 (12-01/02 closes), then ~497 | Counter-trend bounce into 475 resistance; downtrend intact (ADX 37) |
| AAPL | 349.46 | 352.54 (14:45Z RH) | 351.48 | 344.69 | 307.03 | 50.9 | 1.36 vs 2.38 (below) | +2.1% / +9.3% | +4.1 pp | S 342.6-343.7 (11-20 close / lower BB); R 358.5-359.5 (11-27 closing high) | Rangebound near highs; momentum fading, no edge |
| SHOP | 147.02 | 151.27 (14:45Z RH) | 140.92 | 153.77 | 131.59 | 52.4 | -3.00 vs -4.57 (above, rising) | -1.3% / +1.3% | +0.7 pp | S 140.9-141.7 (SMA20, 12-03/04 closes); R 152.5 (cloud bottom) to 153.8 (SMA50) and 156.24 (12-07 high) | Constructive bounce above 20d and 200d, but at 151 it is pushing into 152-156 resistance; the 146-150 entry zone holds better R/R |
| CRWD | 245.47 | 259.84 (14:46Z Tauric movers) | 231.54 | 244.28 | 182.74 | 53.1 | 3.13 vs -1.65 (above) | +13.2% / +15.2% | +15.1 pp | S 243.6-244.3 (12-07 low / SMA50), 232-235; R 267-272 (12-03/04 closes), 278.4 (12-03 high) | Uptrend with wide ranges (ATR 16.9 ≈ 6.9%); today's +5.9% is a news chase |
| FTNT | 168.39 | 178.81 (14:46Z Tauric movers) | 137.68 | 156.47 | 135.14 | 64.3 | 3.98 vs -2.33 (above) | +41.7% / +7.7% | +43.6 pp | S 164.6 (12-03 close), 156.5 (SMA50); R 178.3-182 (12-04 close / 12-07 high), 194.75 (52w closing high) | Overextended; above the upper Bollinger band (169.9) and the Street's targets |

SPY reference (Tauric history): close of 721.14 on 2026-12-07. Its 1m return is -1.92% and its 3m return is -6.14%.

## 3. Screen: constructive 1-4 week long setup?

The criteria are a supportive Tauric 12-month view, constructive technicals, and no earnings in the next 5 trading days (12-08 to 12-14).

| Symbol | Tauric supportive? | Technicals constructive? | Earnings clear? | Result |
|---|---|---|---|---|
| NVDA | No (no stance; yesterday's was neutral) | No | Yes (02-24) | Fail |
| MSFT | No (neutral, cut from positive) | No (below its 20d and 50d, MACD below signal) | Yes (01-27) | Fail |
| AAPL | No (neutral) | Mixed (above its 50d and 200d, MACD below signal, ADX 10) | Yes (01-28) | Fail |
| **SHOP** | **Yes (positive)** | **Moderately** (above its 20d and 200d, MACD above signal, but below its 50d) | **Yes (02-10)** | **Pass, conditional.** Better entry on a pullback to 146-150; today's 151.27 sits under the 152-156 resistance, and FOMC (12-09) and CPI (12-10) come first |
| CRWD | No (neutral) | Yes | Yes (03-02) | Fail on Tauric view |
| FTNT | No (neutral; price above mean target) | Extended | Yes (02-04) | Fail |

## 4. Tauric call log

38 calls in total, including failed ones:
- 2 `get_equity_movers`.
- 10 `get_security_research`: 5 succeeded, NVDA came back `response_too_large` and returned no data, and 4 were `rate_limit_exceeded` (CRWD 3 times, FTNT once). The rate-limited calls probably used no credits.
- 6 `get_security_thesis`.
- 6 `get_security_technicals`.
- 6 `get_security_calendar`.
- 7 `get_security_history`, including SPY.
- 1 `list_news` (MSFT).
