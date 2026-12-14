# 02 - Tauric coverage sweep: broad and sector ETFs (SPY, QQQ, IWM, XLK, XLF)

Run date: 2026-12-14 (Mon), written about 09:40 ET. Research only. No orders placed and no Robinhood tools called.

## Sources and conventions

- **Tauric research** = `get_security_research`, pulled 2026-12-14. All five reports: `data_session` 2026-12-11, `prepared_for` 2026-12-14, generated 2026-12-14 about 10:11-10:14Z. None of the research responses has a `freshness.stale` field. The **stance is Tauric's opinion** about 12-month total return (positive means more than +10%; neutral means -10% to +10%). It is not our view.
- **Tauric thesis** = `get_security_thesis`. The thesis revisions are dated differently, and some are older than the report (noted for each symbol).
- **Tauric technicals** = `get_security_technicals`, with data through 2026-12-11 (settled through 2026-12-10). These give RSI(14), MACD/signal, SMA50/200, ATR (Tauric's period), ADX and the Ichimoku lines.
- **Tauric history** = `list_security_history` 1d, from 2026-06-12 to 2026-12-11 (127 bars, split- and dividend-adjusted, `freshness.stale=false`). The 12-11 bar was still "unsettled" but its session was complete.
- **Computed** = our own python on the Tauric closes. SMA20 = mean of the last 20 closes. 1m return = from the 2026-11-11 close (21 sessions). 3m return = from the 2026-09-14 close (63 sessions). 6m return = from the 2026-06-12 close. RS vs SPY = (1+r_sym)/(1+r_SPY)-1. ATR14c = simple 14-session average true range. Support and resistance come from pivot highs/lows in the daily bars.
- **Calendar** = `get_security_calendar`. For all five ETFs it returned `earnings: null` (as expected for ETFs) and an **empty dividends list**, so no ex-dates were confirmed. The ex-div estimates below come from the prior-year ex-dates quoted in Tauric's reports and are marked **est.**
- SPY benchmark returns (computed): 1m -7.17%, 3m -7.07%, 6m -4.42%.

## Summary table

| Symbol | Tauric stance (report 12-14, data 12-11) | Close 12-11 | vs SMA50 | vs SMA200 | RSI | MACD vs signal | ADX | RS vs SPY 1m / 3m | Next event | 1-4 wk read |
|---|---|---:|---:|---:|---:|---|---:|---|---|---|
| SPY | neutral | 705.36 | -5.8% | -3.8% | 36.8 | below (hist -1.10) | 38.7 | - / - | Ex-div est. ~12-18/19; Dec quad-witching 12-18 | No long. Put setup only on a failed rally into 725-727 |
| QQQ | neutral | 640.57 | -7.0% | -6.5% | 43.0 | above (hist +0.76) | 21.3 | -0.05% / -2.70% | Anthropic joins NDX 12-21 (about $12.7B forced buying); ex-div est. ~12-21/22 | None. Watch: MACD crossed up but price is below every MA |
| IWM | neutral (thesis 12-01, stale) | 263.30 | -4.2% | -5.7% | 38.4 | below (hist -0.52) | 27.3 | +0.19% / -1.34% | Ex-div est. ~12-15/16 (this week) | No long. Bearish structure (SMA50 below SMA200) |
| XLK | **positive** (thesis 12-10, pre-Fed) | 156.07 | -11.1% | -9.5% | 41.2 | above (hist +0.33) | 22.8 | -3.58% / -8.76% | Ex-div est. ~12-21/22 | None. Tauric is positive but technicals are the weakest of the group |
| XLF | neutral (thesis 12-03, thin) | 54.29 | -3.4% | +0.4% | 35.3 | below (hist -0.26) | 10.9 | -0.25% / **+2.80%** | Ex-div est. ~12-21/22 | Watch only. Testing the 200d; the only one with positive 3m RS |

**Constructive 1-4 week long setup (supportive Tauric view + constructive technicals + no earnings within 5 trading days): none.** XLK has the only supportive Tauric stance, but its technicals are the opposite of constructive. XLF has the best relative technicals, but Tauric is only neutral and its momentum is still falling.

---

## SPY - State Street SPDR S&P 500 ETF Trust

**Tauric stance: neutral** (12-month return expected between -10% and +10%). Report `data_session` 2026-12-11, `prepared_for` 2026-12-14, generated 2026-12-14T10:11Z. No stale flag. Thesis revision rv_9b21ef7591458d7e, generated 2026-12-14T08:39Z (current).

**Key drivers (Tauric thesis/report, 2026-12-14):**
- Forward P/E is 19, the lowest since end-2023 (aol.com, 2026-11-19).
- The S&P 500 is still +6.6% price / +7.8% total return YTD through early December (fool.com, 2026-12-12).
- 2026 SPY dividends are about 6% above the same point in 2025 ($5.59 through three payments) (aol.com, 2026-12-14).
- Goldman and UBS see S&P 500 targets of 8,200-8,700 by late 2027 (fool.com, 2026-12-12).
- Macro is not recessionary: Q3 GDP +4.3%, unemployment 4.0% (Nov), claims 193k (week ending 12-05) (Tauric macro).
- Short-term oversold: MFI(6) 11.2 and 75-session z-score -2.36 (Tauric market data, 2026-12-11).

**Key risks (Tauric):**
- Fed funds futures price two more hikes by June 2027 after the 12-09 hike to 4.00-4.25% (aol.com, 2026-12-05).
- CAPE is about 40 and the Buffett indicator about 250% (aol.com, 2026-11-19).
- NVDA is about 8% of SPY (247wallst, 2026-11-27).
- Section 301 tariff increases on China, the EU and 14 other economies are reportedly being prepared (247wallst, 2026-11-25).
- 10Y yield 4.93%, 30Y 5.30% (2026-12-10).

**Catalysts:** The thesis's listed catalysts (Fed 12-08/09, jobs 12-04, CPI 12-10, Huang testimony 12-03) are all **past**. The shutdown deadline was 12-11/12; Tauric gives no resolution status. The open question is the timing of the Section 301 tariffs.

**Next earnings / ex-div:** No earnings (ETF; calendar `earnings: null`). Ex-div is not in the calendar (empty list). The prior-year ex-date was 2025-12-19 (Tauric report), so the **est.** is about 2026-12-18 (Dec quarterly; unconfirmed).

| Metric | Value | Source |
|---|---:|---|
| Close 12-11 | 705.36 | Tauric history/technicals, 2026-12-11 |
| Intraday 12-14 | ~708.8 | caller-provided context |
| SMA20 | 725.30 (close -2.75%) | computed, Tauric closes to 12-11 |
| SMA50 | 748.92 (close -5.8%) | Tauric technicals, 12-11 |
| SMA200 | 733.24 (close -3.8%) | Tauric technicals, 12-11 |
| SMA50 vs SMA200 | above (no death cross yet) | Tauric technicals, 12-11 |
| RSI(14) | 36.84 | Tauric technicals, 12-11 |
| MACD / signal / hist | -9.16 / -8.06 / -1.10 (below signal) | Tauric technicals, 12-11 |
| ADX | 38.7 (strong trend, down) | Tauric technicals, 12-11 |
| ATR | 12.96 (Tauric); ATR14c 13.28 | Tauric technicals 12-11; computed |
| Return 1m / 3m / 6m | -7.17% / -7.07% / -4.42% | computed |
| RS vs SPY | n/a (benchmark) | - |
| Bollinger lower / mid | 695.77 / 725.30 | Tauric technicals, 12-11 |
| Support | 701.80 (12-11 low), 702.75 (12-10 low); 695.45 (11-25 low); 686.75 (11-20 low, 6m low) | Tauric history |
| Resistance | 720.3 (EMA10) / 725.6-727.6 (12-09 and 12-10 highs); 741.32 (12-02 swing high); 748.9 (SMA50) | Tauric history/technicals |

**1-4 week swing read:** No long setup. Price is below SMA20/50/200, MACD is below its signal and ADX 38.7 confirms a strong downtrend. Oversold readings (z -2.36, MFI6 11) make the near-term risk a snap-back, so a put or short setup makes sense only on a failed rally into 720-727, with the risk line above 741. A close below 701.80 opens 686.75.

---

## QQQ - Invesco QQQ Trust

**Tauric stance: neutral.** Report `data_session` 2026-12-11, `prepared_for` 2026-12-14, generated 2026-12-14T10:13Z. No stale flag. Thesis rv_d7da59b8dd3f0bb3, generated 2026-12-14T08:37Z (current).

**Key drivers (Tauric):**
- Forward P/E is about 17.4, the lowest since March 2020 (news, 2026-12-11).
- Projected Nasdaq EPS growth is +44% for 2026 and +26% for 2027 (news, 2026-11-24).
- QQQ took in a record $19.0B of inflows over Nov 2-25 (news, 2026-12-01).
- Anthropic joins the Nasdaq-100 on 12-21; J.P. Morgan estimates about $12.7B of index buying (news, 2026-12-11).
- NVDA revenue was $115.8B, +103% y/y (news, 2026-11-18).

**Key risks (Tauric):**
- Short interest is 11% of shares outstanding, the highest since 2023 (news, 2026-11-18).
- The Fed hiked 12-0 to 4.00-4.25% on 12-09, and QQQ fell 3.23% to 632.60 on 12-10 (news, 2026-12-11/12).
- AI-financing stress: Nscale paused construction, and OpenAI is reportedly behind its Q4 targets (news, 2026-12-04/11).
- NVDA disclosed material weaknesses in its controls and asked for 5 extra days to file (news, 2026-12-07).
- Concentration: top-10 holdings are 46.1% and tech is more than 60% (news, 2026-11-25 / 12-07).
- An Elliott Wave target of $579 (news, 2026-11-24).

**Catalysts:** **Upcoming: Anthropic added to NDX at the 12-21 open** (thesis, "upcoming"). The NVDA 10-Q filing is undated (due within 5 days of 12-04). The SpaceX lockup (12-08) and the Fed (12-09) are past.

**Next earnings / ex-div:** No earnings (ETF). The calendar dividend list is empty. QQQ pays quarterly (TTM 3.091 per Tauric report), and the Dec ex-date is typically around the 3rd week of December, so the **est.** is about 12-21/22 (unconfirmed).

| Metric | Value | Source |
|---|---:|---|
| Close 12-11 | 640.57 | Tauric history/technicals, 12-11 |
| SMA20 | 651.37 (close -1.66%) | computed |
| SMA50 | 688.70 (close -7.0%) | Tauric technicals, 12-11 |
| SMA200 | 685.27 (close -6.5%) | Tauric technicals, 12-11 |
| SMA50 vs SMA200 | above (converging) | Tauric technicals, 12-11 |
| RSI(14) | 43.02 | Tauric technicals, 12-11 |
| MACD / signal / hist | -10.86 / -11.63 / +0.76 (**above signal**) | Tauric technicals, 12-11 |
| ADX | 21.3 (weak trend) | Tauric technicals, 12-11 |
| ATR | 17.62 (Tauric); ATR14c 18.23 | Tauric technicals; computed |
| Return 1m / 3m / 6m | -7.21% / -9.58% / -11.01% | computed |
| RS vs SPY 1m / 3m / 6m | -0.05% / -2.70% / -6.89% | computed |
| Support | 631.66 (12-10 low), 631.68 (12-11 low); 619.0 (BB lower); 607.74 (11-25 low); 606.23 (11-20 low, 6m low) | Tauric history/technicals |
| Resistance | 648.8 (EMA10) / 651.4 (SMA20); 657.43 (12-10 high); 675.47 (12-03 swing high); 688.7 (SMA50) | Tauric history/technicals |

**1-4 week swing read:** None for now. MACD has crossed above its signal and the 12-10/12-11 lows held at about 631.7 (a double low), but price is below SMA20/50/200 and relative strength is negative over 3m and 6m. A long trigger would need a close above about 657 (the 12-10 high), with a stop under 631. The Anthropic inclusion on 12-21 is a flow tailwind, but it is index rebalancing and largely a wash for the ETF itself.

---

## IWM - iShares Russell 2000 ETF

**Tauric stance: neutral.** Report `data_session` 2026-12-11, `prepared_for` 2026-12-14, generated 2026-12-14T10:12Z. No stale flag on the report. **However, the thesis is stale**: revision rv_7cb954494e17970a was generated 2026-12-01 (evidence cutoff 12-01) and still lists the December Fed decision as an upcoming catalyst. The report itself also frames the Fed hike as "94% priced", although it has already happened. Only 5 news items were in the 30-day window.

**Key drivers (Tauric thesis, 12-01):**
- Leadership is rotating away from AI megacaps toward value, cyclicals and small caps (247wallst, 2026-11-05).
- AllianceBernstein expects Russell 2000 EPS growth to outpace the S&P 500 through 2027 (fool.com, 2026-11-19).
- JPMorgan's SMID strategy has delivered alpha YTD (fool.com, 2026-11-19).
- Vanguard's long-run base case favors small/value (thesis).

**Key risks (Tauric):**
- Tudor holds IWM puts on $8.75B of shares, likely a hedge (fool.com, 2026-11-25).
- Higher rates hurt small caps: the hike materialized on 12-09, and the 10Y is 4.93% (Tauric macro, 12-10).
- China tariffs could rise to 40% (zerohedge, 2026-11-29).
- Core PCE was 3.3% y/y in October (zerohedge, 2026-11-29).

**Catalysts:** The Fed decision (now past; the hike was delivered on 12-09). The Nasdaq overnight session (thesis-dated 12-06, now past). No forward catalysts are listed.

**Next earnings / ex-div:** No earnings (ETF). The calendar is empty. The prior-year ex-date was 2025-12-16 (Tauric report), so the **est.** is about 2026-12-15/16, **this week**. The prior payment was 0.842/share, about 0.3% of the price, and the price drops by that amount on the ex-date.

| Metric | Value | Source |
|---|---:|---|
| Close 12-11 | 263.30 | Tauric history/technicals, 12-11 |
| SMA20 | 270.32 (close -2.60%) | computed |
| SMA50 | 274.97 (close -4.2%) | Tauric technicals, 12-11 |
| SMA200 | 279.30 (close -5.7%) | Tauric technicals, 12-11 |
| SMA50 vs SMA200 | **below** (bearish cross) | Tauric technicals, 12-11 |
| RSI(14) | 38.41 | Tauric technicals, 12-11 |
| MACD / signal / hist | -2.08 / -1.56 / -0.52 (below signal) | Tauric technicals, 12-11 |
| ADX | 27.3 (trending) | Tauric technicals, 12-11 |
| ATR | 5.09 (Tauric); ATR14c 5.02 | Tauric technicals; computed |
| Return 1m / 3m / 6m | -6.99% / -8.31% / -9.67% | computed |
| RS vs SPY 1m / 3m / 6m | +0.19% / -1.34% / -5.49% | computed |
| Support | 262.33 (12-11 low); 259.30 (BB lower); 260.84 (11-25 low); 256.32 (11-20 low, 6m low) | Tauric history/technicals |
| Resistance | 269.7 (EMA10) / 270.3 (SMA20); 273.32 (12-09 high); 278.25 (12-04 swing high); 279.3 (SMA200) | Tauric history/technicals |

**1-4 week swing read:** No long. SMA50 is below SMA200, MACD is below its signal and ADX 27 shows a down-trend. The rotation thesis predates the hike and has not shown up in relative strength (3m RS -1.3%, 6m RS -5.5%). A put or short setup makes sense on a failure at 270-273, targeting 256-257. An ex-div this week would also mechanically lower the price.

---

## XLK - State Street Technology Select Sector SPDR ETF

**Tauric stance: positive** (12-month total return above +10%). Report `data_session` 2026-12-11, `prepared_for` 2026-12-14, generated 2026-12-14T10:13Z. No stale flag on the report. **However, the thesis is partly stale**: revision rv_f567ba2fc43f7215 was generated 2026-12-10T08:39Z (cutoff before the 12-10 session) and only 12 news items were in the window. The thesis still lists the December Fed decision as an "undated" future catalyst and describes Huang's resignation. Other Tauric reports note he was reinstated (11-23). The report's own "single most important risk that would change the stance" is a December Fed hike, **and that hike happened on 12-09**. Treat the positive stance with caution because its key stated risk has already occurred.

**Key drivers (Tauric):**
- Forward P/E is just above 20, framed as a "valuation reset" (thesis, 12-10).
- After six prior 6% single-day drops near record highs since 1989, tech made new records within 2-7 months, except in 2000 (news, 2026-12-03).
- XLK was +84% one year after the 2020 drops and +39% one year after the 2025 drops (thesis).
- Expense ratio 0.08%, AUM $106B (news, 2026-11-12 / 11-26).
- Strong macro growth (GDP +4.3%, Q3).

**Key risks (Tauric):**
- The IT sector had two single-session drops of more than 6% in November: -7.3% on 11-05 and -7.1% on 11-20 (news, 2026-12-03).
- Concentration: AAPL ~18%, MSFT 12%, NVDA 11%; top 3 about 40% (news, 2026-12-09).
- S&P put NVDA's AA rating on CreditWatch Negative (thesis).
- Morgan Stanley flagged the biggest defensive rotation in 25 years (thesis).
- Core PCE 3.3%, 10Y 4.93%.
- Tech is down about 25% from its 10-06 peak (news, 2026-11-23).

**Catalysts:**
- The December Fed decision is listed as "undated" in the thesis but is **past** (12-09 hike).
- An NVDA earnings call without Huang is listed as "upcoming" with no date. This is likely outdated given Huang's reinstatement, and NVDA reported on 11-17.
- The open question is the outcome of the NVDA accounting probes.

**Next earnings / ex-div:** No earnings (ETF). The calendar is empty. The prior-year ex-date was 2025-12-22 (Tauric report), so the **est.** is about 2026-12-21/22 (about 0.22/share).

| Metric | Value | Source |
|---|---:|---|
| Close 12-11 | 156.07 | Tauric history/technicals, 12-11 |
| SMA20 | 160.72 (close -2.90%) | computed |
| SMA50 | 175.48 (close -11.1%) | Tauric technicals, 12-11 |
| SMA200 | 172.42 (close -9.5%) | Tauric technicals, 12-11 |
| SMA50 vs SMA200 | above | Tauric technicals, 12-11 |
| RSI(14) | 41.19 | Tauric technicals, 12-11 |
| MACD / signal / hist | -4.54 / -4.87 / +0.33 (**above signal**) | Tauric technicals, 12-11 |
| ADX | 22.8 | Tauric technicals, 12-11 |
| ATR | 5.74 (Tauric); ATR14c 5.90 (3.7% of price) | Tauric technicals; computed |
| Return 1m / 3m / 6m | -10.49% / -15.21% / -15.35% | computed |
| RS vs SPY 1m / 3m / 6m | **-3.58% / -8.76% / -11.43%** | computed |
| Support | 153.46 (12-11 low), 153.96 (12-10 low); 150.93 (BB lower); 148.39 (11-25 low); 148.09 (11-20 low, 6m low) | Tauric history/technicals |
| Resistance | 159.3 (EMA10) / 160.7 (SMA20); 162.10 (12-10 high); 168.36 (12-03 swing high); 172.4 (SMA200) | Tauric history/technicals |

**1-4 week swing read:** None. Tauric's positive view is a 12-month mean-reversion call. On a 1-4 week horizon XLK has the worst trend and relative strength of the five (-11% vs SMA50, 3m RS -8.8%). The MACD cross-up is the only constructive signal. A speculative long would need a close above 162.10 (12-10 high) to confirm, with the stop below 153.4. That gives about 1.5 ATR of risk against a first target near 168. It does not qualify as constructive today.

---

## XLF - State Street Financial Select Sector SPDR ETF

**Tauric stance: neutral.** Report `data_session` 2026-12-11, `prepared_for` 2026-12-14, generated 2026-12-14T10:14Z. No stale flag. **The thesis is thin and dated**: revision rv_47c12c0637403045 was generated 2026-12-03T16:49Z, the thesis lists no catalysts, and only **1 news item** was in the 30-day window. The report predates the Fed hike in its news content.

**Key drivers (Tauric):**
- Insurers benefit from higher rates, and XLF is up about 10% from its 2025 close (fool.com/aol.com, 2026-11-13).
- Loose financial conditions: NFCI -0.422 and STLFSI -0.45 (week ending 12-04).
- GDP +4.3%, and the curve is positively sloped (10Y-2Y +0.14, 12-11).
- TTM dividend yield 1.52% (Tauric, 12-11).

**Key risks (Tauric):**
- Tepid bank loan demand; 83% of bank executives expect the economy to stay the same or worsen (IntraFi via fool.com, 2026-11-13).
- 30Y mortgage rate 7.23% (week ending 12-10).
- AI/tech volatility spillover (247wallst, 2026-11-25).
- No analyst, insider or filing data are available.

**Catalysts:** None listed by Tauric. Externally, big-bank Q4 earnings typically start in mid-January, outside the 5-day window. XLF itself has no earnings.

**Next earnings / ex-div:** No earnings (ETF). The calendar is empty. The prior-year ex-date was 2025-12-22 (Tauric report), so the **est.** is about 2026-12-21/22 (about 0.19/share).

| Metric | Value | Source |
|---|---:|---|
| Close 12-11 | 54.29 | Tauric history/technicals, 12-11 |
| SMA20 | 56.38 (close -3.71%) | computed |
| SMA50 | 56.19 (close -3.4%) | Tauric technicals, 12-11 |
| SMA200 | 54.06 (close **+0.4%**) | Tauric technicals, 12-11 |
| SMA50 vs SMA200 | above | Tauric technicals, 12-11 |
| RSI(14) | 35.32 | Tauric technicals, 12-11 |
| MACD / signal / hist | -0.35 / -0.09 / -0.26 (below signal, widening) | Tauric technicals, 12-11 |
| ADX | 10.9 (no trend / range) | Tauric technicals, 12-11 |
| CCI(14) | -208 (extreme) | Tauric technicals, 12-11 |
| ATR | 0.944 (Tauric); ATR14c 0.93 | Tauric technicals; computed |
| Return 1m / 3m / 6m | -7.40% / -4.47% / +2.50% | computed |
| RS vs SPY 1m / 3m / 6m | -0.25% / **+2.80% / +7.24%** | computed |
| Support | 54.285 (12-11 low) / 54.20 (BB lower); 54.06 (SMA200); 53.72 (09-29 low); 52.81 (10-01 swing low) | Tauric history/technicals |
| Resistance | 55.83 (EMA10); 56.27-56.83 (12-10 / 12-09 highs); 57.56 (12-02 swing high); 60.04 (11-05 high, 6m high) | Tauric history/technicals |

**1-4 week swing read:** Watch only, not a long yet. XLF is the only symbol above its SMA200 and the only one with positive 3m and 6m RS vs SPY. However, it closed on its low for the session at the lower Bollinger band, MACD is diverging lower and ADX 10.9 says the range has no trend. Tauric is neutral, with a stale and thin thesis. A conditional long would need a hold of the 54.0-54.3 / SMA200 zone and a reclaim of about 55.8 (EMA10), with the stop under 53.7. That is about 2 ATR of risk against a target of 56.8-57.5. A daily close below 53.7 turns it into a breakdown below the 200d.

---

## Data-quality notes

- `get_security_calendar` returned an empty `dividends` list for all five ETFs. The ex-div dates above are **estimates** from prior-year patterns. Confirm them before holding any position through the third and fourth weeks of December. IWM's estimated ex-date (about 12-15/16) falls inside this week.
- The IWM (12-01), XLF (12-03) and XLK (12-10) theses predate the 12-09 Fed hike and/or the 12-10 selloff. The SPY and QQQ theses are fresh (12-14).
- Tauric call usage for this sweep: 30 successful calls (5 research, 5 thesis, 5 calendar, 5 technicals, 10 history). There were also 11 attempts rejected by the shared 60/min rate limit; those returned errors with no data.
