# AVGO, Quant Research, 2026-12-10 (Thu, market open; post-earnings session)

Research only (paper mode). No Robinhood or order tool was called.

**Data**
- Daily bars: Tauric `get_security_history` (1d, `split_dividend_adjusted`, `complete:true`, `stale:false`). Three one-year pages: 2023-12-11 to 2024-12-09, 2024-12-10 to 2025-12-09, and 2025-12-10 to 2026-12-09. That is 752 sessions. The 12-09 bar is `unsettled`.
- SPY: 1y, same tool.
- Intraday:
  - Tauric 15m bars: 14:30Z bar 331.60 → 339.89; 14:45Z bar closed 342.56.
  - Tauric `get_quotes` at 14:52:28Z: **344.80** (+8.99%). Day: open 323.96, high 345.17, low 323.50. Volume 11.5M vs a 26.2M average, about 22 minutes in.
  - The caller's Robinhood price at 14:50Z is **344.02** (+8.74%), used below.
- Indicators: from `raw/stocks-technicals-tauric.json` (through 12-09, so before today's move). ATR(14) Wilder = 17.58, matching Tauric.
- **Today's move is mostly an intraday rally, not an opening gap.** The open was only +2.4% above the 12-09 close (316.37). The rest came after the open, after the FQ4 report of 12-09 after the close.

## 1. Returns (close to close, through 12-09; today's +8.7% is not included)

| Window | From | AVGO | SPY | Relative |
|---|---|---:|---:|---:|
| 1w | 12-02 | -7.0% | -1.9% | -5.1pp |
| 1m | 11-09 | -1.0% | -3.7% | +2.7pp |
| 3m | 09-10 | -12.2% | -4.1% | -8.0pp |
| 6m | 06-10 | -14.7% | +0.4% | -15.1pp |
| 1y | 2025-12-10 | -22.8% | +6.5% | -29.4pp |

At the live 344.02:
- 3m return is about -4.5%; 1m is about +7.7%.
- 1y closing range: 291.53 (11-05) to 479.94 (06-02); intraday high 493.32 (06-03).

## 2. Risk

- **Realized volatility (annualized):** **75.6% over 20d**, 60.6% over 60d, 50.9% over 1y. Recent volatility is elevated: the stock swung ±5-14% on 11-05, 11-09, 11-11, 11-12, 11-20 and 12-04.
- **ATR(14):** 17.58 (5.1% of price). Today's range so far is 21.7, or 1.2 ATR.
- **Max drawdown, 1y (closes):** -39.3%, from 479.94 (2026-06-02) to 291.53 (2026-11-05). **Not recovered.** The live price is still -28% below that peak.
- **Beta and correlation vs SPY:**
  - 1y (249 returns): beta **2.16**, correlation 0.64.
  - 60d: beta 2.22, correlation 0.75.

## 3. Trend and levels (live 344.02)

- **Price vs averages:**
  - SMA20 328.55: +4.7%.
  - SMA50 335.03: +2.7%.
  - SMA200 366.17: **-6.1%**.
  - The SMA50 is below the SMA200, so the longer trend is still down.
- **Pre-move indicators (12-09):** RSI 46.2; MACD -4.56 vs signal -3.97 (bearish); ADX 12.8 (no trend).
- **Ichimoku cloud:** 342.96-350.07. **Price is inside the cloud right now.**

| Type | Level | Dates / reason |
|---|---|---|
| Resistance | **343-350** | Cloud; 11-11 close 345.22; 12-01 pivot high 346.06; today's high 345.17. Price is testing this now. |
| Resistance | 354.05 | 11-18 close |
| Resistance | **364.4-369.8** | 11-12 close 364.36; SMA200 366.2; 11-12 / 11-19 highs 369.82 / 369.26. Target zone. |
| Resistance | 380.84 | 10-06 pivot high |
| Support | 335.0 | SMA50 |
| Support | 328.5-330 | SMA20; 12-01 low 330.00 |
| Support | **323.5-324** | Today's open and low. A close below it fails the reaction. |
| Support | 316.4-318.0 | 12-09 close and high (pre-earnings level) |
| Support | 300.75 / 291.5 / 278 | 12-07 low / 11-05 close low / 11-25 low |

## 4. Base rates

### (a) Earnings reactions, 2024-03 to 2026-09 (11 reports in the Tauric 3y window)

Reaction-day close-to-close moves:

| Date | Move |
|---|---:|
| 2024-03-08 | -7.0% |
| 2024-06-13 | **+12.3%** |
| 2024-09-06 | -10.4% |
| 2024-12-13 | **+24.4%** |
| 2025-03-07 | **+8.6%** |
| 2025-06-06 | -5.0% |
| 2025-09-05 | **+9.4%** |
| 2025-12-12 | -11.4% |
| 2026-03-05 | +4.8% |
| 2026-06-04 | -12.6% |
| 2026-09-03 | -2.7% |

**Positive reactions >5% (n = 4), measured from the reaction-day close:**

| Reaction day | Next 5 sessions | Next 20 sessions | Worst low within 20 | Traded back to pre-earnings close? |
|---|---:|---:|---:|---|
| 2024-06-13 | -1.2% | +2.4% | -6.6% | no |
| 2024-12-13 | -1.8% | +1.7% | -3.2% | no |
| 2025-03-07 | +0.3% | **-24.7%** | -28.4% | yes, 03-26 (tariff selloff) |
| 2025-09-05 | +7.5% | +1.2% | -2.9% | no |

- Median: about -0.5% over 5 sessions and about +1.5% over 20 sessions.
- 3 of 4 never gave back the move. None made a large further gain within 20 sessions.
- The one borderline case, 2026-03-05 (+4.8%), was followed by -5.3% over 20 sessions.

### (b) All +5% up days, 3y (n = 38, 2024-01-19 to 2026-12-01)

| Measure | +5% days | Every day (unconditional) |
|---|---|---|
| Next 5 sessions | median **-0.5%**, 16 of 38 up | median +0.3% |
| Next 20 sessions | median +1.5%, 22 of 36 up | median +2.3%, 59% up |
| +7% before -7% (20 sessions) | 53% target / 42% stop | |
| Trade-scaled: +5.9% (364.4) / -7.6% (318) | 55% target / 42% stop | |

- Subset where the stock was **below SMA200** (n = 6):
  - 2025-04-07 / 04-11 and 2026-03-31 rallied +22-31% over 20 sessions.
  - **2026-11-09 (+8.8%), 11-12 (+5.5%) and 12-01 (+5.4%) all reversed to the -7% stop within about 2 weeks.**
  - Today is the **4th +5% day in 5 weeks**.
- *Inference:* a single +5% day carries no reliable edge for AVGO. In the current regime, the last three each faded.

## 5. Tone (Tauric `list_news`, `security:AVGO`, collapsed to stories)

- **Coverage:** 20 most recent stories, 12-10 03:05Z to 13:57Z. The 14-day window was not exhausted, because of the request budget.
- **Counts:**
  - Sentiment: **5 bullish, 14 mixed, 1 neutral, 0 bearish**.
  - Impact: 18 high, 2 medium.
  - Every AVGO-specific story is bullish. The "mixed" ones are macro wraps (Fed hike, NVDA 10-Q, government-shutdown risk).
- **Bullish facts cited:**
  - FQ4 revenue $35.44B vs $34.88B est.
  - AI semis +245%.
  - FQ1 guide $38.7B vs $37.0-37.2B.
  - FY27 AI semis raised to **$125B from $115B**.
  - $20B buyback; dividend +11%.
  - About 15-16x FY27 EPS (RBC).
- **Cautions inside the coverage:**
  - Hock Tan counts on only about 60% of roughly 40 tracked AI data-center sites coming online in 2028.
  - XPU mix pressure on gross margin.
  - "2027-28 expectations high" (RBC).
  - Nscale paused an Anthropic campus.
- *Inference:* the tone is uniformly positive on the print. Fundamentals are not the risk; positioning and the overhead levels are.

## 6. Trade math (live 344.02)

| Plan | Entry | Stop | Risk | Target 364.4 (11-12 close / SMA200 zone) |
|---|---:|---:|---:|---|
| Chase now | 344 | 318 (below 12-09 high and today's low; 1.5 ATR) | 26 (7.6%) | 20.4 → **0.78R** |
| Pullback (preferred) | 331-335 (SMA50 / 12-01 low) | 318 | about 15 | about 31 → **2.1R** |
| Strength confirmation | daily close > 350.1 (above cloud), entry about 351 | 333 (below SMA50) | 18 | 13 → 0.7R to 364; 1.6R to 380.8 |

## Verdict

**Do not chase today. Conditionally constructive on a pullback.**

- Fundamentals and news tone are strongly positive.
- But the price is already in the 343-350 cloud and resistance zone, with the SMA200 (366) 6% above. The entry pays **0.78R**.
- AVGO's history gives no edge after +5% days (median -0.5% over 5 sessions; the last three in this regime all failed).
- Beta is 2.2 into a hawkish-Fed tape and the 12-11 funding deadline.
- **Preferred (inference):** a limit at 331-335 (SMA50 / 12-01 low) over the next 1-5 sessions. Stop 318, target 364, about 2.1R.
- **Invalidation:**
  - A daily close below **323.5** (today's open and low) fails the earnings reaction.
  - A close below **316.4** (the pre-earnings close) negates it entirely.
- Watch today's close. A close in the top quarter of the day's range (above about 340) is constructive; a close back under 335 points to another fade like 11-12 and 12-01.
