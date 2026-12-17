# 02 - Stock sweep (Tauric), 2026-12-17

Universe: NVDA, MSFT, AAPL, ANET, ARM, MRNA. Research only. No orders were placed and no Robinhood tool was called.
Raw JSON is in `raw/<SYM>-<tool>.json`. Large inline results were transcribed. Research report bodies are abridged to their key figures, thesis content is complete, and history bars are complete for 2026-06-17 to 2026-12-16 (127 bars, page 1 plus page 2 merged).

Source key: **R** = Tauric get_security_research, **Th** = get_security_thesis, **T** = get_security_technicals, **H** = list_security_history, **C** = get_security_calendar, **N** = list_news, **Q** = caller-supplied Tauric get_quotes at 14:35Z on 12-17. All R and Th items were fetched on 2026-12-17, and all T and H data runs through 2026-12-16.

## Freshness check

| Sym | R data_session / prepared_for | R generated | T through (settled_through) | H freshness.stale | Notes |
|---|---|---|---|---|---|
| NVDA | 2026-12-16 / 2026-12-17 | 09:26Z | 12-16 (12-15) | false | Fresh. The one-session lag seen on 12-15 is gone. T timed out on the first call; the retry was OK. |
| MSFT | 2026-12-16 / 2026-12-17 | 09:34Z | 12-16 (12-15) | false | Fresh. Predates today's Morgan Stanley top-pick note. |
| AAPL | 2026-12-16 / 2026-12-17 | 09:28Z | 12-16 (12-15) | false | Fresh |
| ANET | 2026-12-16 / 2026-12-17 | 09:55Z | 12-16 (12-15) | false | Fresh |
| ARM | 2026-12-16 / 2026-12-17 | 12:50Z | 12-16 (12-15) | false | Analyst input is as of 12-15 (two days old) |
| MRNA | 2026-12-16 / 2026-12-17 | 09:55Z | 12-16 (12-15) | false | **Context-stale:** R known_at 09:49Z and Th cutoff 08:30Z both predate today's cancer-vaccine data (+12.6%, Q) |

None of the R responses carried a `freshness` object. The 12-16 bar is `unsettled` in every H response. MRNA's 2026-08-19 bar is still flagged `unsettled` (H), which is a data quirk with no effect here.

## Summary table

| Sym | Tauric stance (12m, R) | data_session | Key drivers (Th) | Key risks (Th) | Upcoming catalysts (Th) | Next earnings (C) | One-line read |
|---|---|---|---|---|---|---|---|
| NVDA | neutral (-10% to +10%) | 12-16 | Q3 rev $115.8B (+103%); Q4 guide $127.4-132.6B; FY28 growth ~75% | SEC/DOJ/Commerce/state probes; material weakness; fines "could be material"; China shipments halted; S&P CreditWatch neg | Lutnick at Senate Banking **12-17 (today)**; Huang closed House Intel hearing (undated, "this month") | 2027-02-24 | Cheap (13.2x trailing P/E, R) but in a governance crisis with no technical bottom. Today's +7.2% (Q) is a bounce inside a downtrend. |
| MSFT | positive (>+10%) | 12-16 | FQ1'27 rev $92.3B (+19%), Azure +48%, RPO $677B; Copilot 170M users; JPM top-picks list | Nov outage ~$500M; EU DMA gatekeeper; US AI-chip-access probe; ~$170B CY26 capex | Dec-qtr report (undated); EU Data Act 2027-01-12; EC cloud report 2027-05-18; DMA deadline 2027-06-08 | 2027-01-27 | Fundamentally supported (MS top pick today, Q-context) but technically broken below the 200d. Wait for the 447.55 reclaim. |
| AAPL | neutral (-10% to +10%) | 12-16 | ~$5.08T cap; FY26 rev $478.8B; iPhone Duo; $136B FCF; TSMC AZ | GM guide 45-46% (memory); OpenAI suit; SCOTUS Epic; ~40x P/E "Cloud 9 haven" | OpenAI counterclaim answer **12-18**; SCOTUS 2027-01-11; late-Jan earnings; trial 2027-07-19 | 2027-01-28 | A crowded defensive in an ADX-confirmed short-term downtrend, holding above a rising 200d. No edge. |
| ANET | positive (>+10%) | 12-16 | Q3 rev +58.5%; FY26 $13.3B, 2027 ~$18.5B; AI rev to $7B; Dell'Oro +2pt share; $14.4B cash, no debt | Top-2 customers 26%/16%; Broadcom dependency; AI-capex selloffs (-11.6% on 11-20); Ullal 10b5-1 sales | Q4 vs $3.90-4.00B guide; >10GW by end-2027; $7B 2027 AI rev | 2027-02-09 | Strongest tape in the group (+14.4pp RS vs SPY). Now at the top of the range, and MU tonight is event risk. See the ANET assessment. |
| ARM | positive (>+10%, execution-heavy) | 12-16 | Hyperscaler server share >50%, >60% by end-26; AGI CPU $15B of $25B FY31; Q2 FY27 rev $1.44B (+27%) | Hunterbrook/SoftBank related-party; 76-77.5x fwd P/E; AGI CPU GM high-30s/low-40s; royalty +8% | Earnings early Feb; AGI CPU launch early 2027; MHS standard "coming months" | 2027-02-03 | Today's +9.8% (Q) is a relief rally into the 186-197 resistance zone (upper BB and 50d). Trend not repaired. |
| MRNA | neutral (-10% to +10%) | 12-16 | Intismeran Ph3 -42% risk; Q3 first profit ($162M); mFLUSIVA EU CHMP+; mNEXSPIKE RWE | Arbutus up to $2.25B; DB Sell PT 175; safety-records story; FY26 loss ~$2.9B | Intismeran BLA end-2026 (may slip); JPM HC conf 2027-01-11 | 2027-02-12 | Today's +12.6% on new cancer-vaccine data (Q) is **not in Tauric R/Th**. Event-driven, ATR ~7.5%. Neutral until the gap holds. |

No stock has earnings in the next 5 trading days (12-17 to 12-23, per C). Sector event risk: **MU reports after the close today** (caller context; Wells Fargo cut MU to hold). That is directly relevant to ANET, NVDA and ARM through AI/semis sentiment.

## Technicals

SMA20 and 20-day relative strength are computed from H closes. The 20-day return runs from the 2026-11-17 close to the 2026-12-16 close. SPY's 20-day return is -5.0% (`raw/SPY-list_security_history.json`, written by the other agent: 11-17 close to the 12-16 close of 696.15; SPY SMA20 718.06). RS = stock 20-day return minus SPY 20-day return. SMA50/200, RSI14, MACD, ADX and the other indicators come from T, through 12-16. Support and resistance come from 6-month H bars.

### NVDA
- Last close 123.28 on 12-16 (T, H). Live 132.19, +7.2% (Q 14:35Z).
- SMA20 140.18 (H) | SMA50 177.68 | SMA200 198.84 (T). Price is below all three, and the 50 is below the 200 (T).
- RSI14 33.0 | MACD -15.21, signal -15.04, hist -0.17 | ADX 46.5 (a strong trend, and the trend is down) | ATR 9.18 | BB 112.48 / 140.18 / 167.89 (T).
- 20d: -20.6% vs SPY -5.0%, so **RS -15.6pp** (H).
- Support: 118.25 (12-16 intraday low, 6-month low), 119.11-119.22 (12-15 low and close). Resistance: 124.3-125.6 (11-20 low, 12-10 close), 132.9-134.4 (12-08/12-09 highs), 138.8-141.2 (12-04, SMA20/BB mid), 150-153 (late-Nov / early-Dec closes) (H).
- **Verdict: bearish-put candidate on rejection, not at market.** Today's bounce takes price into the 132-134 shelf. A failure in 134-141 (the SMA20 and BB mid at 140.18) with Lutnick and Huang headline risk is the put setup. A close above 141 cancels it. No long setup: ADX 46.5 shows a strong downtrend, and price is 48% below the 52-week closing high (R).

### MSFT
- Last close 422.29 on 12-16 (T, H). Live 433.95, +2.8% (Q). Morgan Stanley named MSFT a top pick today with a $650 PT (caller context, not yet in R).
- SMA20 468.27 (H) | SMA50 504.42 | SMA200 447.55 (T). The 50 is still above the 200, and price is below both.
- RSI14 27.8 (oversold) | MACD -22.30, signal -17.75, hist -4.55 | ADX 41.3 | ATR 15.21 | BB lower 414.83 | z75 -2.80 (T).
- 20d: -16.4% vs SPY -5.0%, so **RS -11.5pp** (H).
- Support: 418.67 (12-16 low), 414.8 (lower BB), then 380-390 (July base) and 347.9-351.5 (6-month low, 06-25). Resistance: 427.95-443.25 (12-11/12-14 range), **447.55 (SMA200)**, 450-460 (12-04/12-07), 468 (SMA20) (H, T).
- **Verdict: neutral.** The standing trigger is unchanged: a long only on a **close > ~447.55** (200d reclaim). Oversold readings and the analyst upgrade make a squeeze to 440-447 plausible. Below the 200d it is still a falling knife, with ADX 41 in a downtrend.

### AAPL
- Last close 326.57 on 12-16 (T, H). Live 325.39 (Q).
- SMA20 346.66 (H) | SMA50 345.57 | SMA200 309.53 (T). Price is below the 20 and 50 and above a rising 200.
- RSI14 32.4 | MACD -3.83, signal -0.67, hist -3.16 (bearish cross) | ADX 32.0 | ATR 7.21 | BB lower 328.44, already pierced (T).
- 20d: -7.2% vs SPY -5.0%, so **RS -2.2pp** (H).
- Support: 323.2 (12-16 low), 315-316 (Sep lows), **309.5 (SMA200)**, 300-302 (Aug base). Resistance: 332.7-333.4 (12-14/12-15), 338-342 (12-10/12-11), 345.6-346.7 (SMA50/SMA20) (H, T).
- **Verdict: neutral, leaning bearish.** A close below 323 opens 309-316, which would be a small put candidate. There is no long setup while price is below 346. Headline on 12-18: Apple's answer to OpenAI's counterclaims is due (Th).

### ANET
- Last close 204.11 on 12-16 (T, H). Live 209.78 (Q), after closes of 190.48 on 12-15 and 204.11 on 12-16. 52-week high 217.41 intraday on 10-09 (H); the 52-week closing high is 216.74 (R).
- SMA20 187.60 (H) | SMA50 187.05 | SMA200 173.09 (T). Price is above all three, and the 50 is above the 200.
- RSI14 59.3 | MACD 2.73, signal 1.71, hist 1.02 | **ADX 19.7 (no established trend)** | ATR 11.74 | BB 164.73 / 187.60 / **210.47 upper** | CCI 133.6 (T).
- 20d: +9.5% vs SPY -5.0%, so **RS +14.4pp**, the best in the sweep (H).
- Support: 204-206 (12-03 high 204.66, 12-14 high 204.05, 12-16 high 206.22, now the breakout shelf), 194.5 (12-16 low), 187-188 (SMA20/50, Ichimoku cloud top 187.88), 184.6 (12-11 low). Resistance: 210.5 (upper BB), 212.16 (11-13 high), **215.4-217.41 (Oct-06 to Oct-09 closes and highs, the 52-week high)** (H, T).
- **Verdict: constructive long, but not at 209.78.** See the assessment below.

### ARM
- Last close 170.79 on 12-16 (T, H). Live 187.47, +9.8% (Q).
- SMA20 165.28 (H) | SMA50 196.64 | SMA200 237.78 (T). The 50 is below the 200. Today's price is above the 20 and below the 50.
- RSI14 48.6 | MACD -10.71, signal -12.84, hist +2.13 (bullish cross from deep negative) | ADX 14.7 (weak) | ATR 13.73 | BB upper 186.64, which today's 187.47 sits on (T).
- 20d: -6.9% vs SPY -5.0%, so **RS -1.9pp** (H).
- Support: 173-170.8 (12-16 high and close), 161-162.5, 148.7-150.3 (12-07/12-08/12-11 lows), 143.55 (11-25, 6-month low). Resistance: 185.9 (12-03 high), 191.65 (11-18), **196.6 (SMA50)**, 207.4 (11-11 high) (H, T).
- **Verdict: neutral.** The bounce is running into the 186-197 resistance cluster (upper BB, 12-03 and 11-18 highs, SMA50). It becomes constructive only on a close above 196.6. A rejection back under 173 would put ARM back on the put list. The analyst input in R is two days old (12-15).

### MRNA
- Last close 220.83 on 12-16 (T, H). Live 248.74, +12.6% on cancer-vaccine data (Q). This catalyst is **not reflected** in R or Th.
- SMA20 231.01 (H) | SMA50 227.62 | SMA200 116.57 (T). Today's price is above all three.
- RSI14 45.1 | MACD 2.08, signal 5.41, hist -3.33 (as of 12-16) | ADX 15.6 | ATR 16.64 (~7.5% of price) | BB upper 270.73 (T).
- 20d: +6.8% vs SPY -5.0%, so **RS +11.7pp** (H).
- Support: 238-235 (12-10/12-11 closes), 231 (SMA20), 227.6 (SMA50), 208.5-218 (12-15/12-16 lows). Resistance: 252.7-258.4 (12-02 to 12-07 closes), 259.7-261.5 (12-02/12-08 highs), 271.39 (12-09), 280.8 / 269.0 close (11-09, 6-month high) (H).
- **Verdict: neutral (event-driven).** A gap-and-go needs a close above 261.5. A hold of 231-238 on any fade would be the lower-risk long entry. With an ATR of 7.5% and Tauric's view not yet updated for today's data, size small or wait for the refreshed report. A Hold consensus with a mean PT of 166 (R) and $254M of CFO 10b5-1 sales (R) argue against chasing.

## ANET: chase or breakout?

**Why it moved on 12-16 (N, collapse=story, 5 stories).** Tauric shows **no ANET-specific hard catalyst on 12-16.** The only 12-16 items are promotional or retail pieces: AOL "3 Unstoppable AI Stocks to Buy Hand Over Fist in December" (bullish, 2 story members; ANET up 49% YTD, 2027 guide of ~$18.5B, $11.4B in purchase commitments) and a Fool piece, "Arista vs. Monday.com" (neutral; picks ANET). The real drivers are older:
- **JPMorgan Analyst Focus List add on 12-14** (N, seekingalpha, bullish, analyst_rating).
- Dell'Oro and Ethernet-switch share data on 12-11 and 12-13 (N): AI back-end Ethernet sales more than doubled, and ANET is #3 after gaining 2 points.
- A broad AI-tech rebound on 12-16 and 12-17. R evidence for ARM and AAPL cites "Tech firms resume market gains on fresh AI-linked investor optimism" and "AI stocks rise after Wall Street rebound" (livemint, 12-17).
- One inconsistency: the JPM item says "insider purchases," but R's Form 4 data shows **no** open-market purchases in 90 days and $773.1M of 10b5-1 sales. The JPM claim likely refers to Coherent.

**Price structure (H, T).**
- 12-14 was a rejection: the high was 204.05, then a close of 189.23.
- 12-16 cleared that shelf: open 198.24, high 206.22, close 204.11. Volume was only 7.97M, about in line with the late-Nov / Dec range of 5-10M and **not breakout volume**.
- Today's 209.78 (Q) is +10.1% in two sessions from 190.48. It sits just under the upper Bollinger Band (210.47), +12% above SMA20/50 (~187), and roughly 1.9 ATR above the 50-day.
- RSI 59 (as of 12-16) is not overbought. ADX 19.7 means no trend has been established yet.

**Assessment: it is a breakout of the 204-206 shelf, but a chase relative to the 212-217 zone.**
- The move cleared the December range high (204-206). In that sense the 12-16 close above 204 was a legitimate short-term breakout. It also met the 12-15 plan's target 1 (202-204).
- The real breakout level is the 52-week high at 216.74 close / 217.41 intraday, which is only 3.3-3.6% above 209.78. Buying at ~210:
  - Plan (b)'s stop at 195 is about 15 points of risk, against about 7 points to 217. That is roughly **0.5:1 R:R**, which is poor.
  - The October attempt at the same zone (10-06 to 10-09 closes of 215.4-216.7) failed into a 22% drawdown to 168.9 by 10-30 (H).
  - MU reports after today's close, with WFC having cut MU to hold (caller context). That is binary overnight risk for AI-hardware sentiment, and ANET fell 11.6% on 11-20 in a similar AI selloff (Th).
- The 12-15 plan's entry (b) explicitly says "after MU" with a limit ≤207. At 209.78 the limit is already exceeded, so the plan itself says **do not chase**.

**Actionable framing (not orders):**
1. **Retest entry (preferred):** after MU, a pullback that holds the 204-206 shelf on a closing basis. Limit 205-207, stop 195 (close basis), target 212-217. R:R is about 1:1 to 217. It is better if MU is received well.
2. **True breakout entry:** a **close > 217.41** on volume clearly above about 8-10M. The next reference is the analyst mean PT of 249.65 (R). Use a stop on a close back below 210.
3. **Avoid:** market-buying into 210-214 today, ahead of MU, under the upper band and the 52-week-high supply.
4. Today's 209.78 is not a guaranteed close. The 12-16 close of 204.11 already gave the reference shelf. Through MU, watch whether today's close holds above 206.

## Setup verdicts (1-4 weeks)

| Sym | Verdict | Trigger / level | Earnings within 5 trading days |
|---|---|---|---|
| NVDA | **bearish-put candidate** (on rejection) | Fails 134-141 (SMA20 140.18); invalidated by a close >141 | No (02-24) |
| MSFT | **neutral** | Long only on a close >447.55 (SMA200) | No (01-27) |
| AAPL | **neutral** (lean bearish) | A close <323 opens 309-316 (small put idea) | No (01-28) |
| ANET | **constructive long** (wait) | Retest of 204-206 holding after MU, or a close >217.41; do not chase at 210 | No (02-09) |
| ARM | **neutral** | A close >196.6 (SMA50) turns it constructive; a close <173 turns it bearish | No (02-03) |
| MRNA | **neutral** (event-driven) | Hold of 231-238 or a close >261.5; ATR ~7.5% | No (02-12) |

## Tauric request log
- 38 Tauric requests across 10 message batches, never more than 4 per message: 6 research, 6 thesis, 7 technicals (including 1 retry), 6 calendar, 12 history (6 symbols × 2 pages), 1 list_news.
- **0 `rate_limit_exceeded` rejections.**
- 1 non-rate-limit failure: NVDA get_security_technicals timed out on the first call and succeeded on the retry.
- No calls were given up on.
