# XLI risk analysis, 2026-12-09 (Wed, FOMC day)

Research only (paper mode). No Robinhood tool was called; no order placed, changed or cancelled.
Question: is XLI a good 1-4 week long swing entry today, and where is it invalidated? Answered from the risk side.
First XLI risk file (new to the shortlist today as a Tauric rotation leader).

**Sources**
- Daily bars: Tauric `get_security_history` (split_dividend_adjusted, `stale:false`) via Quant's `raw/bars-XLI.json`
  (2025-12-09..2026-12-08) + 2025-12-08 bar from `raw/bars-XLI-prior.json`; SPY `raw/bars-SPY.json`.
  Window **2025-12-08..2026-12-08**, 252 bars / 251 returns; 12-08 bar `unsettled`, `session_complete:true`.
- Intraday reference: 168.35 (+0.94%) at 14:45Z (`02-sweep-etfs.md`); 12-08 close 166.77. SMA50 167.4, SMA200 172.35.
- Tauric report (data_session 12-08, neutral) and thesis rv_e625d156663221a2 (`raw/XLI-tauric-*.md`).
- News: Tauric `search_news` (industrials/Boeing/GE/defense since 12-01; tariffs/Section 232/IEEPA since 12-01),
  pulled ~14:52Z 12-09. Articles cited by id.
- FOMC/CPI dates: standard 2026 calendar as I know it, **not verified in Tauric** (list in `SHOP-risk.md`). Indicative.
- Holdings weights beyond "top-10 = 36.5%" (Tauric report) were not fetched; **the data cannot speak to single-name
  weights** (e.g. GE, RTX, BA, CAT shares of the fund).
- Computation: `python3 -I` (`risk.py`, `sim.py`, session scratchpad `risk/`).

## 1. Price risk

| Measure | Value | Note |
|---|---:|---|
| 1-day 95% VaR (historical) | **-1.91%** | Parametric -1.95%; 99% VaR -3.14% |
| 1-day 95% ES | **-2.55%** | |
| Worst / best day | -4.12% (11-05; SPY -4.41%) / +3.90% (11-23) | Both market-wide days |
| Vol, annualized 20d / 60d / 1y | **25.6% / 21.5% / 19.2%** | Short-term vol **33% above** 1y: the highest relative stress of the three |
| Beta vs SPY 1y / 60d | 0.94 (corr 0.74) / 0.87 (**corr 0.83**) | Essentially a market proxy right now |
| Worst 5-day / 5th pct | -7.4% (from 11-13) / -3.2% | |
| Worst 20-day / 5th pct / median | -12.2% (from 03-02) / -7.2% / +0.9% | |
| Max drawdown | **-15.9%**, 186.01 (08-14) -> 156.37 (11-20) | **Not recovered**; now -10.3% below the high |
| Largest down opening gaps | -2.1% (09-14), -2.0% (11-25), -1.6% (04-02), -1.6% (03-03) | Gap 5th pct -1.03%; 1 gap <= -2% |
| Touch within 20 sessions | -3%: 50%, -5%: 24%, **-7%: 16%**, -10%: 2% | |

**Event days (indicative).** FOMC days mean -0.72%, worst **-3.19% (07-29; SPY -1.54%)**, 6 of 7 negative.
CPI days mean -0.30%, worst **-3.38% (06-10; SPY -1.58%)** then +3.24% next day. XLI has moved ~1-2x SPY on bad event days.

**Stop simulation** (20 sessions, stop fill = min(open, stop), stop wins ties, n=232):

| Scenario | Stop first | Target first | Neither | Worst fill | EV |
|---|---:|---:|---:|---:|---:|
| -7% / +3.3% (SMA200 172.35 from ~166.8) | 16% | 50% | 34% | -7.30% | +0.09% |
| -7% / +5% | 16% | 35% | 49% | -7.30% | +0.34% |
| -3% / +3.3% | 47% | 44% | 9% | -3.69% | +0.04% |
Near-zero EV in every variant: the window had a 16% drawdown inside it, and price is below the falling 200-day.

## 2. Sector-specific event risk
- **Tariffs:** Section 301 plans with 20-40% rates on 14 partners incl. China and the EU, hearings in January; new
  semiconductor tariffs effective ~12-04 (art_2qbW, TPM 12-02). Trade deficit $149.5B, third-largest on record (same).
  Auto tariffs on pace for >$100B in 2026; industry investment down on policy uncertainty (art_2oKM, 12-01). IEEPA
  refunds (~$166B) are a tailwind for importers (art_2sQ5, art_2nji). Net: tariff headline risk is two-sided; escalation
  headlines in December are plausible but hearings are in January (inference).
- **Defense:** next year's defense budget reported ~ $1T vs ~$1.5T expected (Bloomberg via art_2ohF, 12-01); defense-tech
  fell 8.4% in Nov, primes ~-4%, LMT -4%. RTX record $340B backlog and raised guide (Tauric report). Funding deadline
  Fri 12-11: a CR rather than an omnibus would delay new defense spending (inference).
- **Boeing / GE:** BA ~35% below its January high, -5% over the past month; consensus 2026 net loss -$1.1B; FCF -$1.9B
  in FY2025; D/E 10x (art_2wdl 12-08; art_2xoo 12-08). GE Aerospace strong (FCF $7.3B FY2025). November BA orders and
  deliveries were due 12-08 11:00 ET; the result was not retrieved here, so **the data cannot speak to it**.
- **Cyclical demand:** ISM Manufacturing 55.4 in Nov, new orders 56.9, 11 straight months > 50; Q3 GDP +3.4%
  (art_2rBo, 12-03). Demand is not the near-term problem; **rates are** (Fed hiking into strength, 10Y ~4.98%).
- **Flows:** Tauric's key risk is a reversal of the >$877M one-sided creations of late November into net selling.

## 3. Top 3 ways the trade loses

| # | Path | Likelihood (1-4 wk) | Size | Early warning |
|---|---|---|---|---|
| 1 | **Hawkish FOMC/hot CPI with XLI acting as a market proxy (60d corr 0.83)** - the 07-29 FOMC (-3.19%) and 06-10 CPI (-3.38%) precedents. | **Most likely** (inference; 6/7 FOMC days negative; 20d vol 33% above norm) | -2% to -4% in 1-2 sessions; -7% stop needs a repeat of the Nov drawdown | 10Y > 5.05-5.1%; SPY fails 733 and loses the 12-08 low (~719); XLI back below SMA50 167.4 |
| 2 | **Rejection at the falling 200-day (172.35)**: SMA50 < SMA200, maxDD not recovered; rally from 156.4 (11-20) stalls and rolls over. | Moderate-high (the -3% variant is a coin flip: 47% stop-first) | -3% to -5% back toward 160-165 | Daily close back under 165 (12-08 low ~164.95); MACD bull cross fails; creations turn to redemptions |
| 3 | **Policy shock: defense-budget shortfall, CR instead of omnibus, or tariff escalation (Section 301)**, hitting primes/BA/machinery. | Low-moderate inside 4 weeks (inference; hearings January) | -2% to -4% | RTX/LMT/NOC/GE fall together; budget headlines; Fri 12-11 outcome |

## 4. Dollar risk, 1 share
- At 168.35 (14:45Z): 7% stop **156.57**, risk **$11.78/share**; worst simulated fill -7.30% -> **$12.29**.
- At 166.77 (12-08 close): stop 155.10, risk $11.67. Note the 7% stop sits right at the 11-20 low (156.37).
- Probability of reaching -7% in 20 sessions: ~16% (window base rate). A technical exit on a close < 165 would cost about
  $3.4/share (-2.0%) from 168.35.
- 1-day 95% VaR on 1 share: **-$3.22**; ES -$4.29.

## 5. Verdict
- **Entered today: ELEVATED risk.** Not a tail problem (no gaps <= -2.1%, $12 max at the stop), but it is a beta-0.9
  market proxy with stressed short-term vol, under a falling 200-day, buying a +0.9% up-day into FOMC and CPI, with a
  ~1:1 or worse payoff to 172.35.
- **After CPI: ACCEPTABLE** if it holds the SMA50 (~167.4) through the print and preferably closes above 172.35; or on a
  pullback limit near 164-165 with a stop below 159.8.
