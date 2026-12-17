# 02 - ETF Tauric coverage sweep (2026-12-17)

Run: 2026-12-17 (Thu, market open). Research only. No orders were placed and no Robinhood tools were called.
Universe: SPY, QQQ, IWM, XLK, XLF, XLE, XLV.
Raw JSON: `raw/<SYM>-<tool>.json`. History is saved as page 1 (`-p1`), page 2 (`-p2`) and a merged file (`<SYM>-list_security_history.json`, 127 daily bars from 2026-06-17 to 2026-12-16).

Source tags: **[R]** = `get_security_research`, **[T]** = `get_security_thesis`, **[TA]** = `get_security_technicals`, **[H]** = `list_security_history` (or values computed from it). Every [R], [TA] and [H] figure is from the 2026-12-16 session unless a date says otherwise.

## Freshness check

| Sym | [R] data_session / prepared_for | [R] generated | [T] revision cutoff | [H] freshness.stale | Notes |
|---|---|---|---|---|---|
| SPY | 2026-12-16 / 2026-12-17 | 12-17 10:18Z | 2026-12-17 | false (p1, p2) | current |
| QQQ | 2026-12-16 / 2026-12-17 | 12-17 10:21Z | 2026-12-17 | false | current |
| IWM | 2026-12-16 / 2026-12-17 | 12-17 10:10Z | 2026-12-17 | false | current, but thin news (7 items) |
| XLK | 2026-12-16 / 2026-12-17 | 12-17 10:17Z | 2026-12-16 | false | thesis 1 day old. The report still cites a "94% probability of a December hike" (11-29 article), which is outdated because the Fed hiked on 12-09. |
| XLF | 2026-12-16 / 2026-12-17 | 12-17 10:19Z | **2026-12-03 (stale)** | false | **STALE THESIS**: 14 days old, no catalysts, only 1 news item in 30 days |
| XLE | 2026-12-16 / 2026-12-17 | 12-17 10:20Z | **2026-11-18 (stale)** | false | **STALE THESIS**: 29 days old. Its catalysts are Q3 earnings, which are already past. Only 2 news items. |
| XLV | 2026-12-16 / 2026-12-17 | 12-17 10:17Z | 2026-12-15 | false | current |

The 2026-12-16 bar is `status: unsettled` in every history, and [TA] `settled_through` is 2026-12-15. Every [TA] has `window.missing: []`.

## Summary table

| Sym | Tauric 12-mo stance [R] | data_session | Key drivers [T] | Key risks [T] | Upcoming catalysts [T] | One-line read |
|---|---|---|---|---|---|---|
| SPY | neutral | 2026-12-16 | Fwd P/E 19 (lowest since late 2023); GS/UBS 2027 targets 8,200-8,700; 2026 dividends +6% YoY | Fed hiked to 4.00-4.25% on 12-09, 10y 4.845%, ~23x earnings; CAPE 40; NVDA 52-wk low (4.95% weight); Section 301 tariffs on 16 economies; JPM 2027 target cut to 7,700 | G20 trade-truce talk on 12-15 (past; the truce expires 01-10); Nov PPI forecast -0.1% m/m (undated); tax-loss selling expected to fade by the end of this week | Oversold correction (-10.6% from high) with ADX 47 trending down. No confirmed low yet. |
| QQQ | neutral | 2026-12-16 | Fwd P/E 17.5 (lowest since 2016); NDX EPS +44% in 2026, +26% in 2027; record $19.0B inflows (Nov); led the 12-16 rebound (+2.3%) on the Micron-Apple memory deal | Bear market, -16.4% from 10-06 high; NVDA -45% since Oct; Fed hike on CPI 3.7%; short interest 11%; Nscale data-center pause; NVDA control weaknesses | **12-21: Anthropic/GM/Hilton join NDX, CoreWeave out (~$12.7B index buying)**; FOMC 01-26/27 (76.9% hike odds) | Death cross on 12-15. Best 20-day relative strength in the group. The rebound is unconfirmed. |
| IWM | neutral | 2026-12-16 | Rotation into small caps/value; AB sees R2000 EPS beating S&P through 2027; JPM SMID alpha; PNC/Fifth Third adding | Tudor $8.75B IWM puts; Fed signaled 2 more hikes in 2027 (floating-rate debt); China tariffs to 40%; VIX ~26 on 12-10 | G20 12-14/15 and ORCL 12-14 (both past). Nothing upcoming is listed. | Below every MA, ADX 37, weak breadth (~700 new lows). Rate-hike path is the main headwind. |
| XLK | neutral | 2026-12-16 | 0.08% fee; fwd P/E just above 20; tech historically hit new highs 2-7 months after 6% drops; XLK +84%/+39% one year after the 2020/2025 drops | Two >6% sector drops in Nov; NVDA volatility and S&P CreditWatch Negative; biggest defensive rotation in 25 years; tech erased its 2026 gains | Fed Dec decision (now past); NVDA's first earnings call without Huang (undated) | Only ETF here with a positive MACD histogram. ADX 20 (no trend). Range-bound between 148 and 168. |
| XLF | neutral | 2026-12-16 | Insurers benefit from higher rates (~+10% vs 2025 close, as of 11-13); Dow +3% post-midterms (11-04) | Tepid loan demand; 83% of bank executives expect the same or a worse economy; tech-volatility spillover | none listed (thesis stale, 12-03) | Broke below the 200d on high volume and sits at a fresh 6-month low. Weakest technicals outside energy. |
| XLE | neutral | 2026-12-16 | YTD +55.4% (as of 10-23); energy EPS +127.6% YoY (FactSet); 0.08% fee, 2.66% yield [R] | WTI -15% in 3 days in early Nov (Iran-war-end bets); 57% put volume; EIA sees ~$80 crude in 2027; hedge-fund de-grossing | Only stale ones: Q3 XOM/CVX/OXY reports, EIA 2027 outlook (thesis 11-18) | Worst momentum in the group (-9.7% over 20 days). RSI 28.8 is oversold, so avoid chasing it lower. |
| XLV | neutral | 2026-12-16 | YTD +19% (~3x the S&P); 4 bear markets outperformed; +25pp vs IT over 3 months; LLY/JNJ/ABBV/MRK +31-34% YTD | Democratic shift brings pharma/insurer scrutiny; Break Up Big Medicine Act; CMS "CRUSH" MA rule; UNH MA membership -935k | All undated: progress on the Warren-Hawley bill, CRUSH rule details, UNH MA trends | Defensive leader in a pullback: above the rising 200d, below the 50d. The long trigger is not met. |

All seven Tauric 12-month stances are **neutral** (expected total return between -10% and +10%).

## Technicals

Price is the 2026-12-16 close [TA `last_value`]. The 20d SMA is computed from [H] (it equals [TA] `bb_middle`). The 50d and 200d SMAs, RSI14, MACD and ADX are from [TA], through 2026-12-16. 20d RS vs SPY [H] = the ETF's return from the 2026-11-17 close to the 2026-12-16 close minus SPY's return over the same window (SPY -4.95%). Support and resistance come from the [H] daily bars (6 months, 2026-06-17 to 2026-12-16).

### SPY: 696.15 (2026-12-16)
- SMA20 718.06 / SMA50 744.09 / SMA200 733.47. Price is below all three. The 50d is still above the 200d (it was ~747/733 on 12-15).
- RSI14 36.1; MACD -12.52 / signal -9.89 / hist -2.63; ADX 47.1 (a strong trend, and the trend is down).
- 20d return -4.95%; RS vs SPY: n/a (this is the benchmark). 5d return -3.95%.
- Support: 686.75 (11-20 low, the 6-month low) and 687.8-688.5 (12-15/12-16 lows). Bollinger lower band 685.75.
- Resistance: 701.9 (12-15 high), 711.4-711.6 (12-11/12-14 highs), 718 (SMA20), then 733/744 (200d/50d).

### QQQ: 638.94 (2026-12-16)
- SMA20 646.30 / SMA50 681.33 / SMA200 685.70. Death cross: the 50d is below the 200d.
- RSI14 44.1; MACD -11.82 / -11.76 / hist -0.06 (flat, about to cross); ADX 20.5 (weak trend).
- 20d RS vs SPY **+2.21pp** (QQQ -2.74%).
- Support: 626.3 (12-15 low), 606.2 (11-20 low, the 6-month low).
- Resistance: 646-650 (SMA20 and 12-14 high 650.16), 657.4 (12-10 high), 675.5 (12-03 high), 681-686 (50d/200d).

### IWM: 258.46 (2026-12-16)
- SMA20 267.16 / SMA50 272.50 / SMA200 278.17. Price is below all three, and the 50d is below the 200d.
- RSI14 36.5; MACD -3.69 / -2.40 / hist -1.28; ADX 37.2 (strong downtrend).
- 20d RS vs SPY +1.41pp (IWM -3.55%). The 5-day return of -4.75% is worse than SPY's.
- Support: 255.3-255.5 (11-20 low, the 6-month low, and the 12-16 low). Bollinger lower band 254.25. Below that, the 52-week closing low is 237.46 (2026-03-30, per [R]).
- Resistance: 261.6 (12-15 high), 265.3 (12-11 high), 267.2 (SMA20), 269.4-272.2 (12-08 to 12-10 highs, 50d 272.5), 277.1 (12-04 high).
- Prior-run idea, put on a failed bounce at 265-269.5: the zone is intact and has not been tested (the 12-16 high was 259.41).

### XLK: 156.53 (2026-12-16)
- SMA20 158.90 / SMA50 172.65 / SMA200 172.66. Price is below all three, and the 50d sits on the 200d.
- RSI14 43.5; MACD -4.66 / -4.82 / **hist +0.16 (bullish cross)**; ADX 20.1.
- 20d RS vs SPY +0.83pp (XLK -4.12%).
- Support: 151.9 (12-15 low), 149.4 (Bollinger lower band), 148.1 (11-20 low, the 6-month low).
- Resistance: 158.9-159.1 (SMA20, 12-14 high), 162.1 (12-10 high), 168.4 (12-03 high and Bollinger upper band), 172.7 (50d/200d).

### XLF: 53.15 (2026-12-16)
- SMA20 55.67 / SMA50 56.16 / SMA200 54.10. Price is **now below the 200d**; the 50d is above the 200d.
- RSI14 32.0; MACD -0.80 / -0.38 / hist -0.42; ADX 26.7.
- 20d RS vs SPY **-1.91pp** (XLF -6.87%).
- Support: 52.49 (12-16 low, the 6-month low) and 52.99 (Bollinger lower band). Below that, the 52-week closing low is 47.48 (2026-03-27, per [R]).
- Resistance: 54.1 (200d), 54.3-54.9 (12-11 range), 55.7 (SMA20), 56.2-56.8 (12-07 to 12-09 highs), 57.1.
- 12-15 volume was 79.9M, the highest since the 11-20 flush. That is distribution.

### XLE: 57.19 (2026-12-16)
- SMA20 61.06 / SMA50 64.02 / SMA200 59.85. Price is below all three; the 50d is above the 200d.
- RSI14 **28.8 (oversold)**; MACD -1.42 / -0.94 / hist -0.48; ADX 34.1.
- 20d RS vs SPY **-4.78pp** (XLE -9.74%), the weakest in the group.
- Support: 56.7-56.9 (12-15/12-16 lows), 54.0-55.4 (mid-July base), 52.3 (07-01 low, the 6-month low).
- Resistance: 58.4-59.3 (12-14/12-15 highs), 59.6-60.1 (the 12-11 gap-down open at 59.64, plus the 200d at 59.85), 61.1 (SMA20), 61.6-62.9.
- Prior-run idea, put on a failed retest of 59.3-60.1: the zone is confirmed as gap and 200d resistance and has not been retested yet.

### XLV: 176.34 (2026-12-16)
- SMA20 181.38 / SMA50 181.02 / SMA200 162.26. Price is below the 20d and 50d and well above the 200d, which is rising (161.0 on 12-02, 162.26 on 12-16, per [R]).
- RSI14 38.6; MACD -1.00 / +0.05 / hist -1.05 (bearish cross); ADX 19.2.
- 20d RS vs SPY +0.15pp (XLV -4.80%). Its 3-month relative strength is still strong, per [T].
- Support: 173.6 (12-16 low), 170.7 (10-14 low), 165-168 (Sep-Oct base).
- Resistance: 177.5 (12-16 high), 179.1-180.0 (12-14/12-15 highs), 181.0-181.7 (50d, 20d, top of the Ichimoku cloud), 182.4 (prior trigger), 186.5 (12-07 high).
- Prior-run idea, long on a close above 182.4: **not triggered**. Price is 3.4% below the trigger, and momentum has rolled over.

## Short-term (1-4 week) setup verdicts

| Sym | Verdict | Rationale / trigger |
|---|---|---|
| SPY | **neutral** | Oversold (RSI 36, %K 14.6) near the 686.75 low, but ADX 47 shows a strong downtrend. Only consider a long on a reclaim of 711-718. A close below 686 opens a test of the March range. |
| QQQ | **neutral** | Best relative strength, MACD about to cross up, and NDX rebalance buying ahead of 12-21. But there is a death cross and price is below 650 resistance. Upgrade on a close above 657. |
| IWM | **bearish-put candidate** | Below every MA, ADX 37, MACD hist negative, weak breadth, and the Fed has signaled 2027 hikes. Keep the prior plan: a put on a failed bounce into 265-269.5. Do not short into the 255 support. |
| XLK | **neutral** | MACD histogram has turned positive, but ADX 20 means no trend. It is range-bound between 148 and 168. No edge until 159 or 152 breaks. |
| XLF | **bearish-put candidate** | First break below the 200d, on volume, at a 6-month low, with negative RS. Conditional entry: a failed retest of 54.1-54.9. RSI 32 means don't chase. The thesis is stale (12-03). |
| XLE | **bearish-put candidate** | Weakest trend and RS. Keep the prior plan: a put on a failed retest of 59.3-60.1 (gap plus 200d). RSI 28.8 is oversold, so wait for the bounce. The thesis is stale (11-18). |
| XLV | **neutral** | Downgraded from long-watch. The 182.4 trigger is not met and MACD has crossed down. The defensive uptrend (200d) is intact. Long only on a close above 182.4, as before. |

No ETF qualifies as **constructive long** today.

## Macro notes (from SPY/QQQ/IWM [R] and [T], 2026-12-17)

- **Fed**: hiked 25bp on 12-09 by a 12-0 vote to **4.00-4.25%** (SPY [R], QQQ [R]). This follows a September hike, and the Fed signaled **two more hikes in 2027** (IWM [R]/[T], 247wallst 12-14). Fed funds futures price two more hikes by June 2027 (SPY [R]). **Next FOMC 2027-01-26/27, 76.9% priced for another hike** (QQQ [T]). Effective FF 4.14% and SOFR 4.20% on 12-15 (SPY [R]).
- **Inflation**: CPI 3.7% y/y through November (SPY [R]; QQQ [R] labels the same print "December CPI"). Core PCE 3.3% y/y in October, the highest since Nov 2023; headline PCE 3.8% (IWM [R], zerohedge 11-29). 10y breakeven 2.09% (12-16). Nov PPI forecast -0.1% m/m, 5.9% y/y (SPY [T], **no date given**).
- **Rates/conditions**: 10y 4.84% and 30y 5.24% (12-15). The 10y was ~4.89% on 12-16 even as a business-activity survey hit a 9-month low (IWM/QQQ [R]). 10Y-3M +0.51 and 10Y-2Y +0.19 (12-16). NFCI -0.433 (loose). HY OAS 3.91%. VIX 23.77 on 12-16, down from 25.40 on 12-15. Earlier peaks: 35.89 (IWM [R]) or "above 40" (QQQ [R]).
- **Growth/labor**: Q3 GDP 4.3% annualized; unemployment 4.0% (Nov); initial claims 193k (week ending 12-05). Goldman raised its recession odds to 20% (SPY [R]/[T]).
- **Policy/political**: the US-China trade truce **expires 01-10**; extension talks at the G20 on 12-15 had no reported outcome. Section 301 tariffs are being prepared on China, the EU and 14 others (no timing). China tariffs could reach 40% if talks fail (IWM [T]). The 12-11/12 shutdown deadline coincided with the Fed and CPI; Tauric does not report an outcome.
- **Street views**: JPM's 2027 S&P target is 7,700 (lowest on the Street; EPS cut to $415). GS/UBS are at 8,200-8,700. Terranova expects tax-loss selling to fade by the end of this week (SPY [T]).
- **Scheduled catalysts in the next 2 weeks (12-17 to 12-31)** found in Tauric:
  - **12-21 (pre-open): Nasdaq-100 reconstitution.** Anthropic, GM and Hilton are added and CoreWeave is removed; about $12.7B of index buying (QQQ [R]/[T]).
  - End of this week: tax-loss-selling pressure expected to fade (SPY [T]).
  - Nov PPI: undated in Tauric.
- **Not covered by Tauric**: the BoJ decision on 12-18, the November PCE release date, and the next jobs report date. None of the SPY/QQQ/IWM research or theses mention them. They need verification from another source before they are used as catalysts.

## Request log

- Tauric requests: **35** (7 ETFs x 5: research, thesis, technicals, history p1, history p2). Sent in batches of at most 4 per message.
- Rejections (`rate_limit_exceeded`): **0**. Retries: 0. Calls given up: none.
- Calendar was skipped as instructed. No Robinhood tools were called and no orders were placed.
