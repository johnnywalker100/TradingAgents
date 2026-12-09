# 02 - Tauric coverage sweep, 2026-12-09

Detail: `02-sweep-etfs.md` (SPY QQQ IWM XLK XLF XLE XLV XLB XLI) and `02-sweep-stocks.md` (NVDA MSFT AAPL SHOP);
compact extracts in `raw/sweep-etfs.json`, `raw/sweep-stocks.json`; report/thesis excerpts in `raw/<SYM>-tauric-*.md`.
Extra names this run: XLB and XLI (Tauric sector rotation leaders 12-09 14:45Z) and SHOP (carried over from 12-08).
Technicals and history: Tauric `get_security_technicals` / `get_security_history`, through the 12-08 close.
Stances are Tauric AI's 12-month opinions, not this run's decisions. No holdings.

| Sym | Tauric stance | Report (data_session -> prepared_for) | Close vs 20/50/200d | RSI | RS vs SPY 1m | Next earnings | Read (1-4 wk) |
|---|---|---|---|---|---|---|---|
| SPY | neutral | 12-08 -> 12-09 | -1.0 / -3.7 / -1.2% | 43.7 | - | n/a | Below all averages; not a long until ~733 reclaimed |
| QQQ | positive | 12-08 -> 12-09 | -1.2 / -6.5 / -5.1% | 44.5 | +0.5 | n/a | Below all; no setup |
| IWM | neutral | 12-08 -> 12-09 | -0.7 / -1.9 / -3.1% | 45.5 | +0.3 | n/a | 50d < 200d; no setup |
| XLK | neutral | 12-08 -> 12-09 | -2.1 / -10.3 / -7.3% | 43.0 | -1.7 | n/a | Weakest; avoid |
| XLF | neutral | 12-08 -> 12-09 | -0.9 / +0.5 / +4.4% | 48.0 | +0.1 | n/a | ADX 5, range 55.8-57.6; no edge |
| XLE | neutral | 12-08 -> 12-09 | +0.5 / -2.7 / +4.9% | 47.7 | +3.2 | n/a | Capped under SMA50 64.4 |
| XLV | neutral | 12-08 -> 12-09 | +0.5 / +3.0 / +14.6% | 55.1 | +1.7 (3m +16.3) | n/a | **Shortlist.** Best trend; ~1:1 R/R at 185, better on 182-184 pullback |
| XLB | neutral (thesis dated 10-12, old) | 12-08 -> 12-09 | -0.4 / +0.1 / +0.5% | 47.9 | -0.1 | n/a | +1.35% today reclaims SMA20; ADX 9, no trend |
| XLI | neutral | 12-08 -> 12-09 | +0.2 / -0.4 / -3.2% | 49.4 | +4.0 | n/a | **Shortlist.** Best 1m RS, fresh MACD bull cross; SMA200 172.35 overhead |
| NVDA | n/a (research `response_too_large`); thesis 12-09 risk-heavy | - | 129.86 vs 151.7 / 190.6 / 200.6 | 31.5 | -28.8 | 2027-02-24 | Downtrend; 10-Q deadline today, DOJ indictment; reject |
| MSFT | neutral | 12-08 -> 12-09 | 476.88 vs 493.6 / 514.2 / 446.4 | 42.4 | -8.5 | 2027-01-27 | -2.5% today on Exchange zero-day / EU DMA; reject |
| AAPL | neutral | 12-08 -> 12-09 | 354.05 vs 351.7 / 345.0 / 307.5 | 55.5 | +5.0 | 2027-01-28 | Range 343-361, ADX 8.7; pass |
| SHOP | positive | **12-07 -> 12-08 (stale: no 12-08-session report)** | 150.85 vs 140.9 / 153.9 / 131.8 | 55.6 | +2.8 (3m +23.7) | 2027-02-10 | **Shortlist.** Testing SMA50/resistance 154-156.3; breakout trigger not yet fired |

No ETF ex-dividend dates were returned by `get_security_calendar`; last year's December ex-dates were ~12-16 (IWM) and
~12-22 (SPY/sector SPDRs) — unverified expectation. No shortlisted name has earnings in the next 5 trading days.

## Shortlist (max 3)
1. **SHOP** - Tauric positive (stale by one session; fresh deep run requested), strongest 3m RS, constructive MACD,
   pressing resistance 154-156.3.
2. **XLV** - Tauric neutral but strong setup: above all averages, 3m RS +16pp, low beta.
3. **XLI** - Tauric neutral but improving setup: best 1m RS (+4pp), MACD bull cross, leading today.
