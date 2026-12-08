# 02 Stock sweep, 2026-12-08 (Tue)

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
