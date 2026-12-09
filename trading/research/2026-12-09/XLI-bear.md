# XLI - devil's advocate (thesis review), 2026-12-09 (Wed, FOMC day)

Role: devil's advocate. Research only, paper mode. No Robinhood tool was called; no order placed.
Same record as the bull case: `01-market.md`, `02-sweep.md`, `XLI-equity.md`, `XLI-macro.md`, `XLI-quant.md`,
`XLI-risk.md`, `raw/XLI-tauric-thesis.md` (rv_e625d156663221a2, generated 11-30). Fresh pull: Tauric
`get_security_quote` XLI at 14:55:06Z: **168.34** (+0.94%), range 166.29-168.59.

**Thesis under review:** entry 166.3-167.0 after CPI, stop daily close <164.0, targets 172.35 / 175.3. Basis: best 1m
RS +4pp, MACD bull cross, ISM 55.4, defense demand.

## 1. Strongest bear case
1. **This is a bounce inside a downtrend.** Death cross 10-23 (SMA50 < SMA200); SMA200 falling (slope -0.30); SMA20
   below SMA50 since 09-02; max drawdown -15.9% not recovered, -10.3% below the high (XLI-quant §3, XLI-risk §1).
2. **T1 is the level that has rejected price four times.** 172.35-173.04: 10-06, 11-03, 12-03, 12-04 (exactly the
   SMA200), then -2.2% on 12-07 (XLI-quant §3). Targeting the ceiling of a downtrend is targeting the likely turn.
3. **The MACD signal is noise.** Seven crosses in 60 sessions; the 11-30 bull cross's histogram already peaked
   (+1.07 on 12-03) and is fading (+0.54) (XLI-quant §3). Price vs SMA50 has flipped five times in six weeks.
4. **The preferred entry has the worst odds.** 166.5 entry / close <164.0 stop / T1 172.35: target-first 31-38% vs
   stop-first **56-58%** (XLI-quant §4). The stop (-1.5%) is 0.75 ATR - inside one normal day (ATR 2.0%, 20d vol
   25.6%, 33% above the 1y norm). Every stop/target variant has EV +0.04% to +0.5% (XLI-quant §4, XLI-risk §1).
5. **It is a market proxy into the events.** 60d correlation 0.83, beta 0.87 (XLI-quant §2). FOMC days 6 of 7
   negative, worst -3.19% (07-29); CPI worst -3.38% (06-10) (XLI-risk §1). SPY itself is below its 20/50/200d
   (02-sweep). The "sector edge" is mostly a bet on the S&P.
6. **"Defense demand" is weaker near-term than the thesis says.** Democrats defeated a $235B+ defense supplemental
   (art_2xJn, 12-09); budget reported ~$1T vs ~$1.5T expected (art_2ohF); AEI: "zero" chance of the base request;
   defense-tech -8.4% in Nov (XLI-macro §3, XLI-risk §2). Level funding to 03-19 is the base case. Big upside is
   deferred to a Democratic Congress in 2027.
7. **"ISM 55.4" cuts both ways.** Strong ISM with slow deliveries is part of why the Fed is hiking (XLI-macro §2);
   hard data is softer: Oct IP -0.43% m/m, Nov payrolls -6k with -78k revisions (01-market, XLI-macro §2). The
   Tauric report's "GDP 4.3%" conflicts with 3.4% elsewhere - the macro inputs are not clean.
8. **Holding-level cracks.** UBER at a 52w low after a downgrade; JPM downgraded GE Vernova (peaking power orders);
   Boeing -5% over a month, D/E 10x (XLI-equity, XLI-risk §2). Tariff escalation (Section 301, 20-40%; truce expiry
   01-10) is two-sided at best. Tauric stance neutral; its thesis is from 11-30 with one undated past catalyst.
9. **Flows already spent.** The >$877M one-sided creations (11-12 to 11-24) predate the 12-03 rejection; Tauric names
   their reversal as the key risk (XLI-quant §5, XLI-risk §2).

## 2. Pre-mortem: three weeks from now the trade hit its stop. What happened?
1. **(Most likely) Noise stop-out in a choppy proxy.** The 166.3-167.0 limit fills on a post-CPI dip (adverse
   selection: it only fills if the market is weakening). One ordinary -2% market day (XLI moves ~SPY) closes it below
   164.0 - the 12-08 low area that already printed 164.95. The 56-58% stop-first analog in action.
2. **Fourth/fifth rejection at the 200-day.** XLI rallies to 171-172.4, fails again under a falling SMA200 as
   rotation fades, and rolls back through 165/164 in the following week.
3. **Rates on inflation, not growth.** Hot core CPI (≥0.3%) or hawkish dots push the 10Y > 5.10%; cyclicals fall with
   SPY (-2% to -4% over 1-3 sessions, back to 162-165 per XLI-macro §5).

## 3. Variant perception
- **Consensus:** Tauric neutral (12-month); intraday rotation gauge "risk-on" with XLI a leader (01-market); Street
  buy at GE (+9.7% to mean) and RTX (+10.6%) (XLI-equity).
- **Where the trade differs:** It treats a two-day rotation reading and one month of RS (+4pp, while 6m RS is -3.3pp)
  as a trend change before the price has confirmed it (no close above 173.04).
- **Unpriced reason?** None. Rotation leadership measured 15 minutes into the session on FOMC day is visible to
  everyone and is the least durable signal on the list.

## 4. Weighing the counter-case
- **Conceded:** Macro direction favours cyclicals if the events pass benignly (ISM 55.4, new orders 56.9, durable
  orders +8% since March); GE initiation at Outperform, RTX $340B backlog are real; tail risk is small (no gap
  < -2.1%, -7% touch 16%); the structural stop is tight in dollars (~$2.5-3.4/share).
- **Answered:** "Best 1m RS" - 6m RS -3.3pp and price under a falling 200-day. "MACD bull cross" - seven crosses in
  60 sessions, histogram already fading. "Defense demand" - supplemental defeated, level funding to March.
- **Unsettled:** whether hawkish dots come with an upbeat growth SEP (XLI-macro §4: much less damaging); the
  12-11 funding outcome; December tariff headlines.

## 5. Thesis-breaking risks
| Risk | Likelihood (1-4 wk) | Early tell |
|---|---|---|
| Hot core CPI / hawkish dots lifting 10Y > 5.10% on inflation | ~30-40% (inference) | SPY fails 733 and loses ~719; XLI back under SMA50 167.4 |
| Rejection at 172.35-173.04 again | ~50%+ (4 prior rejections) | stall below 172 on falling volume; MACD bear cross |
| Shutdown after 12-11 / defense or tariff headline | ~15-25% | RTX/LMT/NOC/GE down together; budget headlines |

## 6. Bear-case strength: **STRONG**
Downtrend structure, a target at a four-time rejection level, a stop inside one ATR with a 56-58% stop-first record
at the preferred entry, and near-zero EV in every variant. Only a daily close above 173.04 (XLI-quant upgrade
trigger) would materially weaken this case.
