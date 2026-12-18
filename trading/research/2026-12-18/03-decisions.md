# Decisions, 2026-12-18

Account: $1,000 at the start. Per-position limit $250 (25%), total premium limit $600 (60%).

## 1. META (signal) -> METU calls: **TRADED**
- **Thesis:** META is breaking out above its 20-day high (712.45, 12-17) while it leads the mega-cap bounce. It sits above its 20/50/200d (644/650/628), and RSI is 65. Now, because the breakout and the market bounce are happening today, not after a future confirmation.
- **Entry** 714.40 (Robinhood 12:15 ET). **Stop** 687 (the 12-17 gap low, 687.50). **Target** 760 (below the 736-771 Oct/Sep resistance band; the Sep high is 779.82).
- **Tests:**
  1. Thesis: pass.
  2. R/R: (760-714.4)/(714.4-687) = 45.6/27.4 = **1.66** ≥ 1.5. Pass.
  3. The trend is up, and the regime reads "either". Pass.
  4. No META earnings before 2027-01-17 in the Robinhood earnings calendar (next report is late January). Pass.
  5. Contract: pass (below).
- **Contract:** METU 2027-01-15 28 call (28 DTE). Bid 1.95 / ask 2.20, mid 2.075, spread 12% of mid, delta 0.54, OI 589, IV 68%. The chain is standard (multiplier 100, no cash component).
  - Alternative considered: the 30 call (1.25/1.30, delta 0.39, OI 1,467). It is cheaper, but the skill prefers a delta near 0.50 when affordable.
- **Fill:** bought 1 @ 2.10 (order 6b256a98…, filled 12:17 ET). Cost $210 = 21% of the account.
- **Exits:**
  - Take-profit GTC sell @ 3.70 (entry +75%). The estimated value with META at 760 (METU about +12.8%, to about 31.45) is about 4.0, so the 3.70 limit is the binding one. Order 6b256aad…
  - Premium stop 1.05 (-50%). Underlying stop: META ≤ 687.
  - Close by 2027-01-05 (10 DTE). Time stop: 15 trading days.
- **Bear case:**
  - The broad market is still under a falling 50d. This is a bounce in a downtrend, and META failed at about 736-747 in October.
  - Holiday-thin trading and a hawkish Fed can fade the rally. Quad-witching pinning today can reverse on Monday.
  - The 2x proxy decays in chop.
  - Early warning: META loses 700 and fills the 12-17 gap, or QQQ is rejected at its 50d (678).

## 2. CCL calls: FAIL (test 2)
- It reported FQ4 this morning: EPS 0.24 vs 0.22 est (Robinhood earnings calendar, verified). It is +7% at 31.39 and above all its MAs.
- But it sits right at multi-month resistance: 31.15-31.60 (June, Oct-Nov highs).
- Stop 29.3 (yesterday's close / gap) = 2.1 of risk. A 1.5:1 trade needs about 34.5, and there is no chart evidence that level is reachable in 1-4 weeks with heavy supply at 31.6. R/R to a defensible target (about 32.5) is about 0.5. Fail.
- Earnings test 4 passes (the report is already out).

## 3. IWM (signal) -> TNA puts: FAIL (test 5)
- Thesis: a failed bounce into the falling 50d (273.1), with the 20d at 268. Entry 267.94, stop 275.6 (12-07 high), target 256 (12-15/16 lows). R/R = 11.9/7.7 = 1.55. Tests 1-4 pass.
- Contract: no TNA put passes the filters.
  - Jan-15: the 50 put (delta 0.50, OI 407, spread 14.7%) costs $335 at the ask, over the $250 limit. The 46-48 puts have OI 47-90 (under 250). The 45 put has delta 0.25 (under 0.30).
  - Feb-19: every strike has OI ≤ 5.
  - The TNA chain is the only IWM proxy in rules.yaml. Fail.

## Watch for next runs
- **IWM put:** fails only on the contract. Recheck TNA liquidity, or consider adding a liquid 1x small-cap proxy to rules.yaml.
- **CCL:** a daily close above 31.6 opens room to the next level.
- **VZ:** at its 60d high (49.56) above all MAs. There is no measurable target yet.
- **KRE/PFE:** oversold put candidates. Short-term they are stretched (RSI 28-30), so wait for a bounce into the 20d.
