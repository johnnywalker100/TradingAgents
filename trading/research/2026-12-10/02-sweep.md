# 02 - Tauric coverage sweep, summary (2026-12-10)

Detail files:
- `02-sweep-etfs.md`: SPY, QQQ, IWM, XLK, XLF, XLE, XLV, XLI.
- `02-sweep-stocks.md`: NVDA, MSFT, AAPL, SHOP, plus three names from the mover lists (AVGO, MU, SNOW).

Raw extracts are in `raw/`. Held positions: none (Robinhood `get_equity_positions`, 14:45Z).
All Tauric daily reports used data_session 2026-12-09 and prepared_for 2026-12-10. None was stale. SHOP's report was
regenerated at 12:41Z. The stance shown is **Tauric's 12-month opinion**; the setup read is our own 1-4 week read.

| Symbol | Tauric stance | Next earnings (Tauric calendar) | Trend vs 20/50/200 (12-09 close) | RSI14 | 1m RS vs SPY | Live (Robinhood 14:50Z) | 1-4 week read |
|---|---|---|---|---|---|---|---|
| SPY | neutral | ETF | below / below / below | 43.9 | 0 | 722.51 (-0.3%) | No setup |
| QQQ | neutral | ETF | below / below / below | 45.9 | -0.1 | about 656 (+0.4%) | No setup |
| IWM | neutral | ETF | above / below / below | 48.3 | +0.2 | 269.77 (-1.0%) | No; testing 268.4 support |
| XLK | neutral | ETF | below / below / below (-9% vs 50d) | 44.4 | -2.2 | 161.8 (+0.6%) | Oversold bounce only; needs >168.36 |
| XLF | neutral | ETF | below / above / above | 46.7 | +0.6 | 55.99 (-0.4%) | No; directionless (ADX 3.9) |
| XLE | neutral | ETF | above / below / above | 48.7 | +5.1 | 62.57 (-0.4%) | Watch for a close >64.44 (50d) |
| XLV | neutral | ETF | at / above / above | 52.1 | +1.3 | 181.86 (-1.1%) | No: below yesterday's 183.5-184.5 hold zone |
| XLI | neutral | ETF | above / above / below | 52.7 | +3.5 | 166.30 (-1.4%) | No: trigger is a close >173.04 (the 200d is 172.32) |
| NVDA | neutral | 2027-02-24 | below / below / below | 33.8 | -21.8 | 131.86 (-0.7%) | No: downtrend plus DOJ/SEC overhang |
| MSFT | **positive** | 2027-01-27 | below / below / above | 36.5 | -12.1 | 460.37 (+0.5%) | Not yet: below 20/50, 200d at 446.7 |
| AAPL | neutral | 2027-01-28 | above / above / above | 53.4 | +4.2 | 350.94 (-0.4%) | Mildly constructive: range 345.9-358.5 |
| SHOP | **positive** | 2027-02-10 | above / at / above | 58.1 | +5.0 (3m +25.8) | 154.15 (+0.0%) | **Best setup**: trigger is a close >156.3 |
| AVGO | **positive** | about Mar-2027 (reported 12-09) | gapped above 20/50, below 200 (366) | 46.2 (pre-gap) | +2.7 | 344.02 (+8.7%) | Conditional: post-earnings gap into the 343-350 cloud |
| MU | positive | **2026-12-17** | above / below / below | 50.0 | +4.5 | about 773 (+4.7%) | **Disqualified** (earnings within 5 days) |
| SNOW | positive | 2027-02-24 | above / below / above | 50.3 | +4.1 | 306.00 (+4.7%) | Mixed: needs a close >310 |

## Shortlist (at most 3): SHOP, AVGO, AAPL
1. **SHOP.** Tauric is positive and yesterday's deep run was positive. It has the best relative strength (3m +25.8 pts).
   The MACD crossed up and the 20d and 200d sit below the price. The trigger (a close above 156.3) is not hit
   intraday: last 154.15. No earnings until 2-10.
2. **AVGO.** Tauric is positive, after a beat and raise last night, with the next earnings about March. But it is up
   8.7% on the day into overhead supply: the cloud at 343-350, 364 and the 200d at 366.
3. **AAPL.** Tauric is neutral, but AAPL is the only mega-cap above all three averages, with positive relative
   strength and defensive quality. It is range-bound, and the breakout level is 358.54.

Rejected: SNOW (an 8th shortlist slot is not allowed, and it is only a test of its 50d), MSFT (downtrend), the ETFs (no
setups), NVDA (legal overhang) and MU (earnings 12-17).

Data notes:
- 4+2 calls hit the Tauric rate limit and succeeded on retry.
- NVDA's report loaded today, after two days of `response_too_large`.
- SHOP's thesis quotes the TSX price in CAD.
- AVGO's report predates today's gap.
- Calendar returned no ETF ex-dividend dates.
- Correction: XLI's 200d is 172.32. The 173.04 we used yesterday is the 12-03 swing high.
