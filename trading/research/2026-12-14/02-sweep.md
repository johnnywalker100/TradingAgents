# 02 — Tauric coverage sweep, 2026-12-14

Detail files: `02-sweep-etfs.md` (SPY, QQQ, IWM, XLK, XLF), `02-sweep-sectors-megacaps.md` (XLE, XLV, NVDA, MSFT, AAPL),
`02-sweep-movers.md` (ANET, MRVL, COHR, from Tauric `get_equity_movers` 2026-12-14).
Every Tauric research report has data_session 2026-12-11 and prepared_for 2026-12-14, and none carries a stale flag. Some theses are older (noted below).
Stances are Tauric's 12-month opinions. Technicals use Tauric data through the 2026-12-11 close. RS = the stock's 1-month return minus SPY's (computed).

| Sym | Tauric stance | vs50d | vs200d | RSI14 | RS 1m | Next earnings | Key driver / key risk | Read (1-4 wk) |
|---|---|---:|---:|---:|---:|---|---|---|
| SPY | neutral | −5.8% | −3.8% | 36.8 | — | ETF | strong GDP / Fed hikes, CAPE 40 | No long; oversold |
| QQQ | neutral | −7.0% | −6.5% | 43.0 | −0.1pp | ETF | fwd P/E 17.4 / AI financing, 11% short interest | None; needs close >657 |
| IWM | neutral (thesis 12-01, old) | −4.2% | −5.7% | 38.4 | +0.2pp | ETF | rotation / rates | None; 50d below 200d |
| XLK | positive (thesis 12-10, before the hike) | −11.1% | −9.5% | 41.2 | −3.6pp | ETF | AI earnings / Tauric's own flip trigger (the hike) has happened | None |
| XLF | neutral (thesis 12-03) | −3.4% | +0.4% | 35.3 | −0.3pp | ETF | steeper curve / credit | Watch only |
| XLE | neutral (thesis 11-18, old) | −8.6% | −1.7% | 32.3 | 0.0pp | ETF | oil 77.7 / broke the 200d on 2× volume | None |
| XLV | neutral (thesis 12-02) | −0.5% | +10.8% | 43.6 | +2.1pp | ETF | defensive, pharma M&A / MACD bear cross | Watch: hold 177, get back above 180.4 |
| NVDA | neutral | −30.9% | −36.1% | 32.6 | −19.3pp | 2027-02-24 | revenue +103% / export probe, material weakness | None (downtrend, ADX 45) |
| MSFT | neutral | −13.8% | −1.6% | 31.9 | −8.3pp | 2027-01-27 | Azure / IIS zero-day, outage | None |
| AAPL | neutral | −2.1% | +9.8% | 40.6 | +2.5pp | 2027-01-28 | relative strength / below 50d | Watch: needs >347 |
| ANET | **positive** | +0.8% | +10.1% | 51.1 | +3.5pp | 2027-02-09 | Q3 rev +58.5%, 2027 target $18.5B / insider selling $832M (90d), 30x fwd | **Shortlist (conditional)** |
| MRVL | positive | −22.2% | −23.0% | 45.0 | −4.6pp | 2027-03-04 | AI custom silicon / downtrend | None |
| COHR | positive | +6.7% | −13.8% | 56.1 | +16.3pp | 2027-02-03 | relative strength, insider buying / below 200d, resistance at 270-277 | Watch |

Shortlist: **ANET only.** It is the one name with a supportive Tauric view, price above a rising 50d and 200d, positive RS, and no earnings within 5 trading days.

Data gaps:
- The sweeps hit Tauric's 60/min rate limit; about 25 calls were rejected and retried or skipped.
- Mover history covers only from 07-23.
- No ETF had an ex-div date in Tauric's calendar; the estimates are in the detail files.
