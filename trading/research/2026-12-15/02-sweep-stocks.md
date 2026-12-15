# 02 - Tauric stock sweep, 2026-12-15

Scope: NVDA, MSFT, AAPL (watchlist), ANET (shortlisted 12-14), ORCL (+10.5% today after FQ2), ARM (+6.6% today). Research only. No orders were placed.

Sources: Tauric `get_security_research`, `get_security_thesis`, `get_security_technicals`, `get_security_calendar` and `list_security_history` (1d bars from 2026-06-15, 2 pages). Raw files are in `raw/<SYM>-<tool>.json`. Close/MA/RSI/MACD/ADX values come from Tauric technicals. I computed the 20-day SMA, the 20-day relative strength vs SPY (using `raw/SPY-list_security_history.json`) and the swing support/resistance levels with python3 from the saved bars. Tauric's stance is a **12-month opinion** written by Tauric AI. It is not a swing signal.

## Freshness flags

- **NVDA price data is stale.** History reports `freshness.stale: true` with bars through 2026-12-11 only, and technicals are also through 2026-12-11. The 12-14 bar is missing, so NVDA figures are one session old. The research is labeled data_session 2026-12-14, but it prices off the 12-11 close of $127.53.
- **ARM thesis is stale:** generated 2026-12-10, 5 days old. Its catalysts list is out of date (Fed 12-9 and the Huang 12-10 testimony have passed). The ARM research report itself is fresh (generated 2026-12-15 12:52Z).
- **ANET thesis** was generated 2026-12-14 08:21Z, so it is one day old. It predates the 12-14 gap-and-reverse.
- **ORCL calendar:** `earnings: null` with reason `not_available_yet`. FQ2 was reported 12-14 after the close. The thesis says FQ3 is "March 2027" (undated).
- For every symbol, the 12-14 bar is `status: unsettled` but `session_complete: true`. Technicals have `settled_through` 2026-12-11.
- Today's moves (ORCL +10.5%, ARM +6.6%, ANET ~191) come from the run brief. They are not in the Tauric bars, which end 12-14.

## Summary table

| Symbol | Tauric stance (12-mo) | Report data_session / generated | Key drivers (thesis) | Key risks (thesis) | Upcoming catalysts (thesis) | Next earnings (calendar) | One-line read |
|---|---|---|---|---|---|---|---|
| NVDA | neutral | 2026-12-14 / 12-15 09:28Z (prices through 12-11) | Q3 FY27 rev $115.8B +103%; Q4 guide $127-133B; FY28 growth ~75% | SEC/DOJ/Commerce/CA AG probes; material weakness; China shipments halted; S&P CreditWatch neg | 12-17 Lutnick at Senate Banking; Huang closed House Intel hearing "this month" | 2027-02-24 | Strong downtrend (ADX 45) with oversold readings and binary governance headlines. No long. |
| MSFT | **positive** | 2026-12-14 / 12-15 09:40Z | Azure +48% to $33.2B; commercial RPO $677B +73%; Anthropic/Intel deals | Nov 12-13 outage (plus a second Dec 13-14 outage per report); EU DMA gatekeeper; capex squeezing FCF (-27% y/y) | 2027-01-12 EU Data Act egress-fee ban; 2027-06-08 DMA compliance deadline | 2027-01-27 | Positive view, but price just lost the 200-day. Oversold falling knife. Conditional long only on a reclaim. |
| AAPL | neutral | 2026-12-14 / 12-15 09:25Z | FY26 rev $478.8B; iPhone Duo sold out; $136B FCF | GM guide 45-46% (memory shortage); 37x P/E; OpenAI suit; SCOTUS App Store | 12-18 answer to OpenAI counterclaims; 2027-01-11 SCOTUS oral args; late-Jan earnings | 2027-01-28 | Pullback within an uptrend (above 200d, below 50d). Neutral stance and no strong setup yet. Watch 325. |
| ANET | **positive** | 2026-12-14 / 12-15 09:44Z | Q3 rev +58.5%; 2026 guide $13.3B, 2027 ~$18.5B; AI rev to $7B in 2027 | Customer concentration (26%/16%); Broadcom dependence; AI selloff; 10Y yields | Q4 vs $3.90-4.00B guide; 10 GW by end-2027 | 2027-02-09 | Positive view and above all MAs, but 12-14 was a failed breakout at 204-205. Plan still valid at 188-192 with a 182 stop. |
| ORCL | neutral | 2026-12-14 / 12-15 09:43Z | OCI rev +146% to $10B; Q3 guide +36-40%; FCF to narrow to ~-$5B, positive 2H FY28 | Record CDS; FCF -$24.4B; OpenAI ~45% of RPO; RPO fell to $638B; $2B Delaware suit | 12-21 VA safety reports due to House VA committee; FQ3 earnings March 2027 | not available (null, `not_available_yet`); March 2027 per thesis | Post-earnings gap inside a downtrend, into 109-112 resistance. Do not chase. Watch for a gap hold. |
| ARM | **positive** | 2026-12-14 / 12-15 12:52Z (thesis 12-10, stale) | Q2 FY27 rev $1.44B beat; AGI CPU guide to $2B through FY28; hyperscaler server share >50% | Hunterbrook short report (SoftBank related-party revenue); 76x fwd P/E; CPU margin dilution | First AGI CPU deliveries in the quarter ending Mar 2027; FQ3 guide $1.54B +/- $50M | 2027-02-03 | Positive view, but trend is deeply negative (-65% from high). Today's bounce sits under 165-167 resistance. Watch only. |

## Per-symbol technicals

Notes: "RS" is the 20-session return minus SPY's 20-session return over the same window, computed with python3 from the saved bars. Support and resistance levels come from the 6-month daily bars (2026-06-15 to 2026-12-14). Bars are split/dividend adjusted.

**NVDA (data through 2026-12-11; stale).** Close $127.53 is below the 20d ($145.56), 50d ($184.58) and 200d ($199.70) averages, and the 50d is below the 200d. RSI 32.6, MACD -15.09 vs signal -14.78 (hist -0.30), ADX 44.9: a strong, established downtrend. ATR $10.07. Over 2026-11-12 to 12-11, NVDA returned -23.1% vs SPY -6.8%, so RS -17.5pp. Support: 6-month low 123.88 (12-11) and the 124.30 capitulation low (11-20, close 125.33). Below that there is no nearby structure. Resistance: 132.9-134.4 (12-08/12-09 highs), then 141.2 (12-04 high) and 150-153 (early-Dec range). The 6-month high is 242.98 (10-06). Bollinger lower band 120.25. The 12-17 Lutnick hearing is a binary headline risk. Not a long setup.

**MSFT (through 2026-12-14).** Close $428.19 is below the 20d ($477.16), 50d ($508.58) and 200d ($447.31). The 50d is still above the 200d, but price broke the 200d on 12-10 (441.60) and extended lower. RSI 29.1, MACD -19.78 vs -15.43 (hist -4.35 and widening), ADX 36.5, MFI 17.1, 75d z-score -3.02: oversold in a strong down-leg. ATR $15.87. Over 11-13 to 12-14, MSFT returned -18.1% vs SPY -7.6%, RS -11.4pp. Support: 427.95 (12-14 low). The 7/30 earnings gap (07-29 close 389.05 to 07-30 low 430.80) is now open to the downside, so the next structural support is roughly 380-390 (07-24 low 379.20 / 07-29 close). Resistance: 440-447 (12-10/12-11 closes plus the 200d), then 460-478 (12-07 to 12-08 range, 12-08 high 477.83, 20d SMA ~477). Tauric is positive on 12 months. The swing tape is not.

**AAPL (through 2026-12-14).** Close $332.67 is below the 20d ($349.18) and 50d ($345.80) but above the 200d ($308.90), and the 50d is above the 200d. RSI 36.3, MACD -1.42 vs 0.84 (bearish cross, hist -2.26), ADX 20.8 (weak trend). ATR $7.48. Over 11-13 to 12-14, AAPL returned -6.6% vs SPY -7.6%, RS +1.0pp, so it is holding up slightly better than the index. Close is below the lower Bollinger band (336.60). Volume rose on the decline (46.1M on 12-14), which Tauric flags as distribution. Support: 325.1-325.6 (11-03 and 10-01 swing lows), then 318-320 (09-04 area). Resistance: 338-341 (12-11 close/12-10 low), then 345.8 (50d) and 351-355 (12-01 to 12-09 range). The 6-month high is 360.83 (11-13).

**ANET (through 2026-12-14).** Close $189.23 is above the 20d ($186.54), 50d ($187.60) and 200d ($172.38), and the 50d is above the 200d. RSI 50.8, MACD 1.80 vs 1.39 (hist +0.42, but fading from 2.00 on 12-11), ADX 14.0: no trend, a range. ATR $11.63 (about 6% of price). Over 11-13 to 12-14, ANET returned -4.1% vs SPY -7.6%, RS +3.8pp, the best of the six. The 12-14 bar opened 190.46, ran to 204.05 and closed 189.23. That is a failed breakout and a bearish reversal at the 12-03 high (204.66), so 204-205 is now a double-top lid. Support: 184.6-188 (12-11 low 184.59, 12-10 low 187.66, 12-07 low 186.32, 20d/50d SMAs ~186.5-187.6), then 175 (11-27 close area) and 154.5-158.3 (11-25 and 11-05 lows). Resistance: 201.75-204.66 (12-10 / 12-14 / 12-03 highs), then 212.16 (11-13 high) and 217.41 (10-09, 6-month high). It traded ~191 this morning, inside the planned 190-192 zone.

**ORCL (through 2026-12-14; today ~+10.5%, so roughly $109 implied).** The 12-14 close of $98.60 is below the 20d ($105.49), 50d ($120.43) and 200d ($148.67), and the 50d is below the 200d. RSI 39.1, MACD -6.88 vs -6.79 (about flat, hist -0.10), ADX 17.9. ATR $6.73. Over 11-13 to 12-14, ORCL returned -21.3% vs SPY -7.6%, RS -14.9pp. The 6-month low is 92.27 (12-07), and swing lows have stair-stepped lower (122.76 on 10-22, 109.21 on 11-06, 99.34 on 11-25, 92.27 on 12-07). Today's gap puts price straight into resistance at 109.2-112.4 (11-06 low, 12-01 high 112.39). Above that: 118.7 (11-23 high), 120.4 (50d) and 123-130.8 (11-11 to 11-16 highs). Gap support: 103.5-103.9 (12-14/12-10 highs). Below that, 97.4 (12-14 low) and 92.3.

**ARM (through 2026-12-14; today ~+6.6%, so roughly $162 implied).** The 12-14 close of $151.90 is below the 20d ($166.84), 50d ($202.20) and 200d ($237.37), and the 50d is below the 200d. RSI 39.3, MACD -12.96 vs -13.61 (hist +0.65, a bullish cross from deeply negative levels), ADX 20.5. ATR $13.69 (about 9% of price). Over 11-13 to 12-14, ARM returned -20.3% vs SPY -7.6%, RS -13.8pp. Support: 148.7 (12-08 and 12-11 lows), then 143.55 (11-25, 6-month low). The 52-week closing low is 104.55 (2026-02-03, per Tauric). Resistance: 162.3-165.4 (12-14 and 12-10 highs) and the 20d SMA ~166.8, then 179.5-185.9 (12-01 to 12-03 highs) and 191.65 (11-18 high). The 6-month high is 452.70 (06-18). Today's bounce runs straight into the 162-167 band.

## Swing candidates (1-4 weeks, long)

Screen: a supportive Tauric stance (positive, or neutral with a strong setup); constructive technicals; no earnings within 5 trading days. All six pass the earnings filter, since the nearest is MSFT on 2027-01-27. Only ANET is constructive enough to rank.

1. **ANET: best candidate, with a tighter trigger than yesterday's plan.** Tauric positive (report 12-15). Above all MAs, RS +3.8pp vs SPY, earnings 2027-02-09.
   - **Entry:** 188-192 on a pullback that holds 186-188 (20d/50d plus the 12-07/12-10 lows). Prefer a green intraday reversal or a close back above 190. Alternative breakout entry: a daily close above 205, which clears the 12-03/12-14 double top.
   - **Stop:** 182, close basis. That is below the 12-11 low (184.59) and both MAs, about 1 ATR under entry.
   - **Target:** 204-205 first (partial), then 212-217 (11-13 high 212.16, 10-09 high 217.41). From 191, risk is about 9 for 13-26 of reward.
   - **Caveat:** 12-14 was a gap-up reversal (204.05 to 189.23) on below-average volume (PVO -7.7), and ADX 14 says range, not trend. If 186 fails on a closing basis, stand aside. Large 10b5-1 insider selling ($832M in 90 days) is a background negative.
2. **MSFT: conditional only, not actionable today.** Tauric positive (12-mo), with deeply oversold readings (RSI 29, MFI 17, z -3.0).
   - **Trigger:** only if price reclaims the 200d with a daily close above about 447-448.
   - **Entry:** 445-450.
   - **Stop:** 425, close basis, below the 12-14 low of 427.95.
   - **Target:** 476-478 (12-08 high / 20d SMA).
   - Without the reclaim, do not buy. The trend (ADX 36.5, MACD hist widening) and the open July gap toward 389-400 argue against bottom-fishing. A second Azure outage on Dec 13-14 is per the Tauric report.
3. **Watch-only (no entry):**
   - **ARM:** Tauric positive, but the trend is broken and the thesis is stale. It would need a close above about 167 (20d SMA / 12-10 high 165.4) before any long, with a stop under 148 and a target of 180-186. That is roughly 1:1, so it does not qualify yet.
   - **AAPL:** neutral. It would only be interesting at 325-328 support with a close-basis stop under 318.
   - **ORCL:** neutral. Do not chase the gap into 109-112 resistance. Revisit if it holds above about 103.5 for 2-3 sessions.

**long_put candidates:** none qualify cleanly. No symbol has a negative Tauric stance.
- **NVDA** has the most bearish tape (ADX 44.9, below all MAs, RS -17.5pp). But it is oversold (RSI 32.6, at the BB lower band), its data is one session stale, and the 12-17 Lutnick hearing is a two-way binary. Watch only: a failed bounce at 133-141 could set up a put later.
- **MSFT** is a secondary put watch only if a bounce fails below 440-447 (the 200d), with target 400-390 (July gap fill). That conflicts with Tauric's positive 12-month stance, so it is low conviction.

## Tauric usage

- Requests sent: 37 (6 symbols x 5 tools = 30, plus 6 second history pages, plus 1 retry).
- Rate-limit rejections: 1 (ARM `list_security_history` page 1, "Retry in 3 seconds"; it succeeded on retry).
- Given up: none.
