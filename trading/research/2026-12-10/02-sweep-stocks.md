# 02 - Tauric coverage sweep: single stocks (2026-12-10, paper mode)

Research only. No orders were placed, reviewed or changed. Prepared ~14:45-15:10Z on Thu 2026-12-10, with the market open.

**Scope:** watchlist NVDA, MSFT, AAPL and SHOP (carried over from yesterday), plus 3 names from today's mover lists: AVGO, MU and SNOW.

**Sources (all Tauric MCP):**
- `get_security_research`: Tauric AI report. The stance is **Tauric's opinion**, not ours.
- `get_security_thesis`: catalysts, drivers and risks.
- `get_security_calendar`: next earnings date.
- `get_security_technicals`: SMA200 and a cross-check of our numbers. Bars run through 2026-12-09; the 12-09 bar is "unsettled" (settled through 12-08).
- `get_security_history`: daily, adjusted, 2026-06-10 to 2026-12-09.
- `get_equity_movers`: session 2026-12-10, refreshed 14:45Z, not stale.

We computed the SMA20/50, RSI14, MACD, returns, relative strength and swing levels ourselves from the history bars, using the 12-09 close. The SMA50, RSI14 and MACD numbers match Tauric's technicals exactly. Our ATR14 is a simple average of true range; Tauric's ATR is Wilder-smoothed. Both are shown.

Compact JSON extracts are in `raw/`:
- `stocks-movers.json`
- `stocks-research-thesis-calendar.json`
- `stocks-technicals-tauric.json`
- `stocks-computed-technicals.json`

## Mover selection (Tauric `get_equity_movers`, 2026-12-10 14:45Z)

| Pick | Lists | Intraday (14:46Z) | Mkt cap | Why |
|---|---|---|---|---|
| AVGO | #1 gainer, #7 active | 341.32, +7.9% | $1.63T | FQ4 beat and raise (AI semis +245%), FQ1 guide $38.7B vs $37.2B. Earnings were last night, so the next print is about 3 months away. |
| MU | #7 gainer, #8 active | 773.52, +4.7% | $875B | $35.16B buyback unlocked 12-09. **Disqualified: earnings 2026-12-17 (5th trading day).** |
| SNOW | #6 gainer | 307.42, +5.1% | $109B | Today's move is not an earnings gap (it reported 12-02). Positive Tauric stance, testing its 50-SMA. |

**Skipped:**
- SKYD ($6.80) and RIVN ($11): low-priced.
- PL: under $10B cap.
- SMDS: $2.4B.
- CLS: foreign (Canadian) momentum name.
- ORCL: fiscal Q2 earnings usually come mid-December. Not verified, so skipped to save budget.
- COHR: we were capped at 3 names.

On the active list, NVDA (#1 by volume, -0.3%) is already on the watchlist. SNDK, SPCX, ANT, INTC, IREN and NOK were not picked.

## Fundamental / Tauric table

| Symbol | Tauric stance (Tauric's opinion) | Report data_session -> prepared_for (generated) | Key drivers (Tauric thesis/report) | Key risks (Tauric thesis/report) | Upcoming catalysts (Tauric thesis) | Next earnings (Tauric calendar) | 1-4 week swing read (ours) |
|---|---|---|---|---|---|---|---|
| NVDA | **neutral** (12m return -10%..+10%) | 12-09 -> 12-10 (09:29Z) | FQ3 revenue $115.8B (+103%), FQ4 guide $127-133B, FY28 growth about 75% | DOJ superseding indictment 12-08 ($2.5B B200/H200 diversion). 10-Q 12-09 discloses a material weakness and "material" fines reasonably possible. SEC, DOJ and Commerce probes. S&P CreditWatch negative. No China data-center revenue. CEO pay cut to $1. | Huang classified House Intel hearing ("this month", undated). Lutnick Senate testimony **12-17**. | 2027-02-24 | Not constructive. Falling knife with an open legal overhang. |
| MSFT | **positive** | 12-09 -> 12-10 (09:29Z) | Azure +48%, cRPO $677B (+73%), Anthropic contracts, P/E about 24x | 11-12/13 outage (about $500M). EU DMA gatekeeper (12-08). US probe of China AI access. FCF -27% y/y, capex over $50B/qtr. | EU Data Act 2027-01-12. DMA deadline 2027-06-08. | 2027-01-27 | Not yet. Fundamentally positive, but the trend is down. Watch the hold of the 200-SMA (446.7). |
| AAPL | **neutral** (12m -5%..+10%, "hold, not a buy") | 12-09 -> 12-10 (09:27Z) | Record Sep quarter, Services $31.6B, iPhone Duo sell-out, FCF $136B. Safe haven with light AI capex. | Memory-cost margin squeeze (GM guide 45-46%), 2027 unit target cut 5.6%, OpenAI suit, Epic case at SCOTUS. About 40x trailing P/E and mean target below price. | OpenAI counterclaim answer **12-18**. SCOTUS oral arguments 2027-01-11. | 2027-01-28 | Neutral to mildly constructive. Defensive leader in a tight 346-359 range. Needs a close above 358.54. |
| SHOP | **positive** (report regenerated 12:41Z) | 12-09 -> 12-10 (12:41Z) | Q3 GMV $119B (+29%), BFCM $18.1B (+24%), Q4 guide low-30s %, FCF margin 22%, Coatue stake, buybacks | About 87x P/E and 65x FCF. Slight GMV/subscription miss. Data class action. AI-agent orders only 0.02% of revenue (Triple Whale). | Q4 earnings (undated). MS "vertical software 2027 inflection". | 2027-02-10 | **Most constructive name here.** Carried-over trigger: close above 156.3 today with the 10Y below 5%. Stop 143.3. |
| AVGO | **positive** | 12-09 -> 12-10 (09:34Z). Report is after the FQ4 release (8-K 16:17 ET 12-09) but before today's +7.9%. | FQ4 revenue $35.44B (+97%), AI semis $22.3B (+245%), FQ1 guide $38.7B, FY27 AI about $115B, dividend +11% | Anthropic leases $161B, about $43.5B residual-value exposure, $42B convertible facility. Alphabet TPU 8i cut (-20% of 2027). FY28 $230B target not reaffirmed. EV/EBITDA 45x. | FQ4 print already out (12-09). No dated forward catalyst in the thesis. | Calendar earnings field `temporarily_unavailable`. FQ4 was reported 12-09, so the next print is about March 2027. Not within 5 days. | Conditionally constructive. Post-earnings gap into the 50-SMA, Ichimoku cloud (343-350) and 200-SMA (366) overhead. Prefer a hold or pullback entry over chasing the gap day. |
| MU | **positive** | 12-09 -> 12-10 (09:34Z) | FY26 revenue $133B, net income $85B, 75% of FY27 contracted, $35.16B buyback live 12-09, FCF yield about 7% | Memory-cycle peak (NAND contract -8% in Nov, TrendForce cut). Antitrust suit. Export rules. Taiwan union dispute. | **FQ1 earnings 12-17** (guide $61.5B, about 86% GM) | **2026-12-17 -> DISQUALIFIED** (earnings within 5 trading days) | Excluded: binary earnings event inside the window. |
| SNOW | **positive** | 12-09 -> 12-10 (09:53Z) | Product revenue +45% (4th quarter of acceleration), FY27 guide raised to $6.232B, NRR 129%, Azure and $6B AWS deals | Product GM 72.6% vs 76%. GAAP loss about $1B TTM. RPO only +21%. $4.3B converts. $470M of insider sales in 90 days. High short interest. | FQ4 earnings (undated in thesis) | 2027-02-24 | Mixed. Testing its 50-SMA and upper Bollinger band (307-310) intraday. Constructive only on a close above 310. |

## Technical table (from Tauric `get_security_history` closes through 2026-12-09; SMA200 from Tauric `get_security_technicals`, through 12-09)

1m = 21 sessions (from 2026-11-09). 3m = 63 sessions (from 2026-09-10). Over the same windows SPY returned **-3.7%** (1m) and **-4.1%** (3m). RS is the stock's return minus SPY's return.

| Symbol | Close 12-09 | SMA20 | SMA50 | SMA200 (Tauric) | Trend vs 20/50/200 | RSI14 | MACD / signal | 1m ret (RS vs SPY) | 3m ret (RS vs SPY) | Nearest support (swing low, date) | Nearest resistance (swing high, date) | ATR14 ours / Tauric |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| NVDA | 132.82 | 149.87 | 188.68 | 200.32 | below / below / below | 33.8 | -14.70 / -14.61 (flat, bearish) | -25.5% (-21.8) | -39.1% (-34.9) | 125.33 (11-20 close low; intraday 124.30) | 138.81 (12-04), 156.42 (12-01) | 12.76 / 10.66 |
| MSFT | 457.89 | 489.92 | 513.19 | 446.71 | below / below / above | 36.5 | -15.33 / -12.51 (bearish) | -15.8% (-12.1) | -6.8% (-2.7) | 450.00 (12-04), then 200-SMA 446.7 | 476.88 (12-08), 20-SMA 489.9 | 17.13 / 16.10 |
| AAPL | 352.27 | 351.87 | 345.47 | 307.88 | above / above / above | 53.4 | 1.57 / 2.09 (slightly below) | +0.5% (+4.2) | +8.0% (+12.1) | 345.87 (12-04) | 358.54 (11-27, 52-week closing high) | 7.54 / 7.30 |
| SHOP | 154.08 | 141.23 | 154.03 | 131.94 | above / at (+0.03%) / above | 58.1 | -0.95 / -3.43 (bullish crossover, histogram +2.49) | +1.3% (+5.0) | +21.7% (+25.8) | 147.02 (12-07), 140.92 (12-03), 142.57 (11-03) | 156.24-157.27 (12-07/12-09 highs). Ichimoku cloud top 162.24. 174.29 (10-21). 179.22 (10-12 high). | 8.72 / 8.21 |
| AVGO | 316.37 (12-09). **341.32 intraday 12-10** | 328.55 | 335.03 | 366.17 | below / below / below at 12-09. Intraday above 20 and 50. | 46.2 | -4.55 / -3.97 (bearish, pre-gap) | -1.0% (+2.7) | -12.2% (-8.0) | 300.86 (11-25), 291.53 (11-05 52-week closing low) | Ichimoku 343-350, 345.22 (11-11), 354.05 (11-18), 364.36 (11-12), 200-SMA 366.2 | 18.99 / 17.58 |
| MU | 739.08 | 705.37 | 832.88 | 789.40 | above / below / below | 50.0 | -31.26 / -44.03 (bullish crossover) | +0.8% (+4.5) | -24.4% (-20.2) | 665.15 (12-08), 594.51 (11-20) | 761.10 (12-03), 789 (200-SMA), 811.30 (11-11) | 69.10 / 62.51 |
| SNOW | 292.24 (12-09). **307.42 intraday 12-10** | 283.67 | 307.31 | 252.28 | above / below / above | 50.3 | -2.89 / -6.32 (bullish crossover) | +0.4% (+4.1) | -11.4% (-7.2) | 282.53 (12-07), 269.54 (11-05) | 299.72 (12-01), 50-SMA 307.3, upper Bollinger band 310.1, Ichimoku 322.5-336.2 | 18.54 / 17.50 |

Additional Tauric technicals (12-09):
- **ADX:** NVDA 42.8 (strong downtrend), MSFT 31.5 (trending down), AAPL 7.4 (no trend), SHOP 16.8, AVGO 12.8, MU 13.9, SNOW 4.3.
- **NVDA:** z-score(75) -2.01 and price at the lower Bollinger band (124.2). Deeply oversold, but in a confirmed downtrend.
- **SHOP:** stochastic %K 82, CCI 161. Short-term extended after +15.5% since 11-25.

## Earnings filter (within 5 trading days = through 2026-12-17)

- **MU: 2026-12-17. Disqualified.**
- AVGO: the calendar earnings field is `temporarily_unavailable`. It reported 12-09 after the close, so the next report is about March 2027. It passes on inference; confirm when the field refreshes.
- All others pass: NVDA 02-24, MSFT 01-27, AAPL 01-28, SHOP 02-10, SNOW 02-24.

Event risks inside the window that are not earnings:
- NVDA: Lutnick testimony 12-17 and the Huang hearing (undated).
- AAPL: OpenAI filing 12-18.
- All names: government funding deadline Fri 12-11.

## SHOP carried-over setup check

- **Trigger:** daily close above 156.3, after CPI, with the 10Y below 5%.
- **CPI:** in line (core +0.2% m/m).
- **10Y:** 4.97% intraday (below 5%).
- **Price:** 12-09 close 154.08. The 12-09 high was 157.27 and the 12-07 high 156.24, so 156.2-157.3 is the near-term ceiling.
- **Status:** cannot be confirmed until today's close. We did not fetch an intraday SHOP quote, to stay within budget, so the main session should check the live price.
- **Risk:** stop 143.3 is 13.0 below 156.3 (about 1.5x Tauric ATR of 8.2). That stop is below the 12-07 swing low (147.02) and the 12-03 low (140.92 close; 137.53 intraday).
- **Room above:** next resistance is the Ichimoku cloud top at 162.24, then 166.9-174.3. That gives roughly 0.5-1.4R to the first two levels and about 1.7R to 179 (the October high).
- **Caveat:** stochastic and CCI are stretched. A close above the trigger would also clear the cloud bottom (152.5).

## Data problems / staleness

- **Freshness:** no research report is stale. Every one is data_session 2026-12-09 and prepared_for 2026-12-10. Neither research nor technicals show `freshness.stale=true`. The movers feed has `stale=false`.
- **12-09 bar:** marked `unsettled` in all histories (settled through 12-08). The SMAs and RSI computed with it match Tauric's own technicals.
- **NVDA research:** succeeded today. The response was 54.8KB and was persisted to a file and read with jq. The prior two days it failed with `response_too_large`.
- **SHOP research:** regenerated later than the others (generated 12:41Z vs about 09:30Z for the rest). The SHOP thesis narrative quotes "$222.80" for Wednesday's move. That is the **TSX/CAD** price, not the Nasdaq USD price (154.08). Do not mix them.
- **AVGO calendar:** earnings field is `temporarily_unavailable` (retry later).
- **AVGO report:** written before today's +7.9% reaction, so its technical section (below all MAs) is now partly outdated.
- **Rate limits:** Tauric returned `rate_limit_exceeded` (60/min) on 3 thesis calls and 1 calendar call. All were retried successfully.
- **Intraday prices:** the only intraday prices are from the movers feed at 14:46Z (AVGO, MU, SNOW, NVDA). We did not pull intraday quotes for MSFT, AAPL or SHOP.

## Tauric request count

42 total, of which 4 were rate-limited rejections. Within the budget of 60.

| Tool | Calls |
|---|---|
| movers | 2 |
| research | 7 |
| thesis | 10 (incl. 3 rejected) |
| calendar | 8 (incl. 1 rejected) |
| history | 8 (7 stocks + SPY) |
| technicals | 7 |
