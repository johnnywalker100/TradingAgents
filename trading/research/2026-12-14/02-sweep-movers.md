# 02 — Tauric sweep: AI-networking / optical movers (ANET, MRVL, COHR)

Run date: 2026-12-14 (Mon), written about 09:40-10:00 ET. Research only. No orders placed, no Robinhood order tools called.

Context: early gainers ANET +6.1%, MRVL +6.3%, COHR +6.3% (intraday % from the run brief, not checked against a quote). Oracle reports after the close today; Micron reports Thu 12-17. Fed hiked to 4.00-4.25% on 12-09; SPY fell on 12-10 (-2.9% S&P per brief) and is below its 50d/200d.

## Sources and method

- Tauric `get_security_research` (report text and stance), `get_security_thesis`, `get_security_calendar`, `get_security_technicals` (through 2026-12-11), `list_security_history` 1d (2026-07-23..2026-12-11, 100 bars, `freshness.stale=false`), `list_news` (instrument, since 2026-12-11) plus one `list_news` topic=semiconductor since 2026-12-14.
- Tauric research for all three: `data_session` 2026-12-11, `prepared_for` 2026-12-14, generated 2026-12-14 09:47-10:20Z. Reports are current (written for today's session). The research payload has no `freshness.stale` field; the history payloads report `stale: false`.
- Computed by me (python, from Tauric daily closes): SMA20, 1m return (21 sessions, base 2026-11-11), 3m return (63 sessions, base 2026-09-14), RS vs SPY (stock return minus SPY return). SPY: close 705.36 on 12-11, 759.81 on 11-11, 758.99 on 09-14, so 1m -7.2% and 3m -7.1%. SMA50/200, RSI14, ATR14, ADX, MACD are Tauric's technicals as of 2026-12-11.
- Only the first history page was pulled (07-23 onward, about 4.7 months), because of rate limits (60 req/min, hit several times) and the credit budget. For older reference levels, 52-week highs and lows are taken from the Tauric research reports.
- "Today ~" prices = 12-11 close x (1 + brief's early %). These are estimates, not quotes.
- Tauric's stance is Tauric's opinion, on a 12-month horizon. It is not a swing signal.

## Summary table

| Symbol | Tauric stance (12m) | Report (data / for) | Close 12-11 | vs SMA20 | vs SMA50 | vs SMA200 | RSI14 | 1m / 3m | RS vs SPY 1m / 3m | ATR14 (% px) | Next earnings |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| ANET | positive | 12-11 / 12-14 | 189.56 | +1.4% | +0.8% | +10.1% | 51.1 | -3.6% / +0.9% | +3.5 / +8.0 pp | 11.36 (6.0%) | 2027-02-09 |
| MRVL | positive | 12-11 / 12-14 | 148.86 | +2.2% | -22.2% | -23.0% | 45.0 | -11.8% / -32.0% | -4.6 / -24.9 pp | 13.02 (8.7%) | 2027-03-04 |
| COHR | positive | 12-11 / 12-14 | 255.83 | +12.0% | +6.7% | -13.8% | 56.1 | +9.1% / -4.0% | +16.3 / +3.1 pp | 23.21 (9.1%) | 2027-02-03 |

Sources: closes from Tauric history (2026-12-11). SMA50/200, RSI, and ATR from Tauric technicals (2026-12-11). Earnings dates from Tauric calendar (2026-12-14). Returns and RS computed.

---

## ANET — Arista Networks

**Tauric stance:** positive (12-month). Report data_session 2026-12-11, prepared_for 2026-12-14, generated 2026-12-14T09:51Z. Current. Thesis revision rv_09b68751, 2026-12-14T08:21Z.

**Drivers (Tauric thesis/report, 2026-12-14):**
- Q3 2026 revenue was $3.66B, +58.5% YoY, which the company called its fastest growth since IPO. Operating income was $1.64B (+67.9%) and diluted EPS $1.22 (+82%) (Tauric fundamentals, Q3 to 2026-09-30).
- FY26 revenue guide was raised to $13.3B. Q4 guide is $3.90-4.00B. The initial 2027 target is about $18.5B, with AI revenue expected to double to $7B (Tauric thesis, citing news 2026-12-08/11).
- Dell'Oro: Arista gained 2 pp of AI back-end Ethernet share in Q3 and is now ranked #3 (news 2026-12-11).
- About $14.4B cash and securities, no debt. TTM operating cash flow is $5.2B (Tauric, 2026-09-30).
- Sell-side: strong_buy, 30 analysts with no holds or sells. Mean target 249.30 (+31.5% vs 189.56) (Tauric sentiment, 2026-12-09).

**Risks (Tauric):**
- Customer concentration: two customers were 26% and 16% of 2025 revenue (fool.com via thesis, 2026-12-10).
- Depends on Broadcom silicon (thesis, 2026-11-19).
- High-beta drawdowns: -11.57% on 11-20 during the AI selloff (thesis, 2026-11-20).
- Heavy insider selling: 229 sales, about $832M over 90 days, with no purchases. CEO sold 311k shares at 201.55 on 2026-12-03 (Tauric insider, to 2026-12-14).
- Premium valuation, about 30x forward P/E (news 2026-12-11). Rates and data-center financing: project-bond spreads have widened 118 bp over 3 months (news 2026-12-10).

**Catalysts:** Oracle earnings tonight (AI-capex read-through, from the run brief). Micron Thu 12-17. Q4 print on 2027-02-09 against the $3.90-4.00B guide (Tauric calendar; EPS est 1.2875, revenue est $3.97B).

**Next earnings:** 2027-02-09 (Tauric calendar). About 8 weeks out.

**Technicals (Tauric technicals/history through 2026-12-11; computed where noted):**

| Item | Value |
|---|---|
| Close 12-11 | 189.56 |
| SMA20 / 50 / 200 | 186.94 (computed) / 187.97 / 172.10, so +1.4% / +0.8% / +10.1% |
| SMA50 vs SMA200 | above |
| RSI14 / ADX | 51.1 / 10.6 (no trend) |
| MACD hist | +0.72, positive but shrinking (was 1.09 the prior session) |
| ATR14 / ATR5 | 11.36 / 10.01 |
| Bollinger 20 | 165.0 / 186.9 / 208.9 |
| Ichimoku cloud | 183.76-190.33; price is inside the cloud |
| 1m / 3m | -3.6% / +0.9%; RS vs SPY +3.5 / +8.0 pp |
| Support | 184.59 (12-11 low); 182.13 (11-30 close); 172.10 (SMA200); 163.99 / 154.51 (11-25 close/low) |
| Resistance | 201.15-204.66 (12-03 close/high); 206.63-212.16 (11-12 close / 11-13 high); 216.74 (10-09, 52w closing high) |
| 52w range (closes) | 116.13 (2026-03-30) to 216.74 (2026-10-09) (Tauric research) |

**Why it is moving today:** Tauric news since 12-11 has no ANET-specific catalyst. What it does show: Dell'Oro/infotechlead data on 12-11 and 12-13 saying Q3 Ethernet switch market grew +51% to $22.3B and AI back-end switch sales more than doubled (bullish, medium impact); positive GARP pieces (aol 12-11); and Broadcom's Q4 coverage on 12-14 (AI revenue +245% to $22.3B, FY AI revenue forecast raised to $125B; fool.com 2026-12-14). The +6% looks like a sector-wide AI-networking bounce and pre-Oracle positioning rather than company news. That is an inference, not a confirmed cause.

**Swing read (1-4 wk):** The only one of the three in a confirmed uptrend: above SMA50/200, SMA50 > SMA200, RS positive. Today's ~6% gap (about 201 est.) runs straight into 201-205 resistance, ADX is flat, and Oracle tonight is a binary. Constructive, but don't chase. Prefer a daily close above about 205, or a pullback that holds about 190-192 (SMA50/cloud), with a stop under about 182.

---

## MRVL — Marvell Technology

**Tauric stance:** positive (12-month). Report data_session 2026-12-11, prepared_for 2026-12-14, generated 2026-12-14T09:47Z. Current. Thesis revision rv_e1e5b92a, 2026-12-14T08:33Z.

**Drivers (Tauric):**
- FQ3 FY27 revenue was $3.155B (+52% YoY). Data center was $2.65B (+75%), 84% of sales (news 2026-12-09).
- FQ4 guide is $3.9B ±5% with adj EPS $1.47, above the $3.75B consensus (news 2026-12-01). The FY28 revenue outlook was raised by $2B to above $22B, and data-center growth is now seen at about 100% (news 2026-12-13).
- Lumentum all-stock deal, $115B EV, targeted to close in CY2027. Management says it is accretive in year 1 with over $1B in synergies (news 2026-12-03/04).
- Partnerships: $2B Nvidia investment and an expanded Google custom-silicon deal (thesis).
- Sell-side: strong_buy from 42 analysts. Mean target 254.33 (+70.9%). The low target of 145 is below the close (Tauric sentiment, 2026-12-11). About 17x forward P/E (news 2026-12-13).

**Risks (Tauric):**
- Dilution: the Lumentum deal raises the share count about 50%, leaving current holders about 2/3 of the company (thesis).
- Regulatory: SAMR approval is pending, with a $3.2B reverse termination fee (news 2026-12-03).
- Target cuts: MS cut to $196 from $300 (11-30), Jefferies to $250 from $450, BofA to $180 from $225. TD Cowen downgraded (news 2026-11-30 to 12-02).
- Drawdown: -52.9% from the 316.28 closing high (2026-06-04). The stock has fallen an average of 3.56% on report days (Tauric research).
- Bernstein sees 2027 cloud capex at about $800B vs $1.5T expected (news 2026-12-06). FCF yield is 1.39% vs a 4.93% 10y yield (Tauric computed, 2026-12-10).
- Insider sales of $11.7M over 90 days with no buys (Tauric insider, 2026-12-14).

**Catalysts:** Oracle tonight. Micron 12-17. Lumentum regulatory milestones (undated). Ex-dividend 2027-01-08 (immaterial; Tauric calendar). FQ4 earnings 2027-03-04 (EPS est 1.4723, revenue est $3.90B).

**Next earnings:** 2027-03-04 (Tauric calendar).

**Technicals (through 2026-12-11):**

| Item | Value |
|---|---|
| Close 12-11 | 148.86 |
| SMA20 / 50 / 200 | 145.61 (computed) / 191.28 / 193.23, so +2.2% / -22.2% / -23.0% |
| SMA50 vs SMA200 | below (bearish) |
| RSI14 / ADX | 45.0 / 15.4 |
| MACD / hist | -9.09 / +3.69 (histogram turning up from deep negative) |
| ATR14 / ATR5 | 13.02 / 10.49 |
| Bollinger 20 | 126.8 / 145.6 / 164.4 |
| Ichimoku cloud | 216.1-228.0, far above price (bearish) |
| 1m / 3m | -11.8% / -32.0%; RS vs SPY -4.6 / -24.9 pp |
| Support | 145.00-142.34 (12-10 / 12-11 lows); 138.97 (12-07 low); 130.93 / 117.80 (11-25 close/low); 122.28 (11-20 close) |
| Resistance | 157.36 (12-10 high); 161.45-165.76 (12-03 close/high); 168.80-174.53 (11-11 close/high); about 191 (SMA50) |
| 52w range (closes) | 73.66 (2026-02-04) to 316.28 (2026-06-04) (Tauric research) |

**Why it is moving today:** No new MRVL-specific item since 12-11 in Tauric news beyond a bullish weekend recap (aol 2026-12-13: record revenue, FY28 guide raised $2B, about 17x forward P/E; high impact). The day's move is consistent with a sector-wide AI-semis bounce helped by Broadcom's strong Q4 and AI guide (fool.com 2026-12-14). That is an inference.

**Swing read (1-4 wk):** A bounce inside a downtrend. Price is below SMA50/200, the death-cross configuration is in place, and the cloud sits far overhead. Today's ~158 (est.) is at 157-166 resistance. Not a long setup. It would need to reclaim about 166-175 first. Avoid or watch only.

---

## COHR — Coherent Corp.

**Tauric stance:** positive (12-month). Report data_session 2026-12-11, prepared_for 2026-12-14, generated 2026-12-14T10:20Z. Current. Thesis revision rv_27cb3e34, 2026-12-14T08:25Z.

**Drivers (Tauric):**
- FQ1 FY27 revenue was $2.37B (+49.9%) and net income $384.7M (+69.9%). Datacom revenue was $1.95B (+79%), 82% of sales (Tauric fundamentals, 2026-09-30; thesis).
- FQ2 guide: revenue $2.65B (+57%), adj EPS growth about 85% (news via thesis, 2026-12-11).
- About $20B five-year PhotonLink contract, ramping in early 2028. NVIDIA invested $2B, with purchase commitments (thesis).
- InP capacity doubled in FQ1 and is set to more than double again by end-2027. $2B buyback approved 2026-11-18 (thesis).
- Insider buying: $53.3M from 3 insiders over 90 days (e.g., Pagliuca bought at 185.51 on 11-20 and about 196 on 11-24) vs $0.64M of sales (Tauric insider, 2026-12-14).
- Analysts: 22 of 27 buy/strong buy. Mean target 367.12 (+43.5%). Low target 228 (Tauric sentiment, 2026-12-12).

**Risks (Tauric):**
- TTM FCF is -$1.83B (operating cash flow -$59M, capex $1.77B). Net debt is $2.45B. Inventory is $3.3B, up $737M in the quarter (Tauric fundamentals, 2026-09-30).
- Bernstein's $800B 2027 capex case plus optical price erosion threatens margins (thesis).
- Short interest is 5% of float or more (thesis).
- China: possible indium-phosphide retaliation against the US optical transceiver curbs (thesis).
- Extreme volatility: ATR is about 9% of price (Tauric technicals).

**Catalysts:** Oracle tonight. Micron 12-17. Final rule on the China transceiver curbs (undated). FQ2 earnings 2027-02-03 (EPS est 2.403, revenue est $2.65B; Tauric calendar).

**Next earnings:** 2027-02-03 (Tauric calendar).

**Technicals (through 2026-12-11):**

| Item | Value |
|---|---|
| Close 12-11 | 255.83 (+7.0% on the day, from 239.19) |
| SMA20 / 50 / 200 | 228.41 (computed) / 239.72 / 296.63, so +12.0% / +6.7% / -13.8% |
| SMA50 vs SMA200 | below |
| RSI14 / ADX / MFI | 56.1 / 4.8 (no trend) / 72.6 |
| MACD / hist | +5.02 / +3.19 (rising) |
| ATR14 / ATR5 | 23.21 / 21.44 |
| Bollinger 20 | 179.9 / 228.4 / 276.9 |
| Ichimoku cloud | 240.75-264.46; price is inside the cloud |
| 1m / 3m | +9.1% / -4.0%; RS vs SPY +16.3 / +3.1 pp |
| Support | 239-241 (SMA50; 12-09/12-10 closes); 229.11 (12-08 low); 218.67 (12-07 low); 169.76 (11-05, 52w closing low) |
| Resistance | 270.04-276.75 (12-03 close/high; upper BB 276.9); 296.63 (SMA200); 337-338 (10-02/10-06 closes) |
| 52w range (closes) | 169.76 (2026-11-05) to 426.89 (2026-06-02) (Tauric research) |

**Why it is moving today:** Tauric news since 12-11 has only a bullish fool.com piece (2026-12-11: optical as the "next AI bottleneck", Goldman's $15B to $154B optical TAM by 2028, about 24x forward P/E). There is no fresh company catalyst. Today's gain is on top of a +7.0% session on 12-11, and is consistent with the sector-wide AI-networking/optical bounce (Broadcom read-through, pre-Oracle). That is an inference.

**Swing read (1-4 wk):** Strongest relative strength of the three, with insider buying near lows. But it is still below a falling SMA200 with ADX about 5, and today's ~272 (est.) is pressing 270-277 resistance and the upper band after two big up days. Watchlist only: a pullback toward 240-245 that holds, or a close above about 277, is needed before it becomes a long. Size for a 9% ATR.

---

## Qualification check (constructive 1-4 week long)

Criteria: supportive Tauric view + constructive technicals + no earnings within 5 trading days.

| Symbol | Tauric supportive | Technicals constructive | No earnings ≤5 TD | Verdict |
|---|---|---|---|---|
| ANET | yes (positive) | yes, marginally (above 50/200, 50>200, RS+). But ADX 10.6, MACD fading, gap into 201-205 resistance | yes (2027-02-09) | **Qualifies, conditional.** Entry on a hold above about 205 or a pullback to about 190-192. Not a gap chase. Oracle tonight is the event risk. |
| MRVL | yes (positive) | no (below 50/200, death cross, cloud far above) | yes (2027-03-04) | Does not qualify |
| COHR | yes (positive) | mixed (above 50, below 200, 50<200, ADX 4.8) | yes (2027-02-03) | Does not qualify yet; watchlist |

Common caveat: all three are high-beta AI-capex names. Oracle (tonight) and Micron (12-17) are sector-wide binary read-throughs inside the swing window. SPY is in a downtrend (1m -7.2%, computed). The Fed chair has signalled tolerance for tighter financial conditions (fool.com 2026-12-14).
