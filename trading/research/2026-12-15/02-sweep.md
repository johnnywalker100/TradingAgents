# 02 - Tauric coverage sweep, 2026-12-15

Detail files: `02-sweep-etfs.md` (SPY, QQQ, IWM, XLK, XLF, XLE, XLV) and `02-sweep-stocks.md` (NVDA, MSFT, AAPL, ANET, ORCL, ARM).
Raw Tauric data: `raw/<SYM>-<tool>.json`. Extra names added from movers: ORCL (+10.5% post-FQ2), ARM (+6.6%), plus ANET carried over from the 12-14 plan.
Tauric stances are Tauric AI's 12-month opinions, not swing signals. Technical figures are from Tauric technicals and bars through 2026-12-14 (NVDA through 12-11, stale).
20-day relative strength (RS) vs SPY was computed with python3 from the saved bars.

| Symbol | Tauric stance | Report data_session | Key drivers | Key risks | Catalysts | Next earnings | Read |
|---|---|---|---|---|---|---|---|
| SPY | neutral | 12-14 | GDP +4.3%, washed-out sentiment | CAPE 40, Fed hikes, NVDA 8% weight | ECB/BoE 12-17, BoJ 12-18, quad witching | n/a | Strong downtrend (ADX 41) into 686.75-695.45 support; rally failed at 741 on 12-02. No long. |
| QQQ | neutral | 12-14 | AI capex | Mega-cap tech derating | Anthropic joins Nasdaq-100 12-21 | n/a | Below its 50d and 200d, on 631.66 support. No long. |
| IWM | neutral | 12-14 | - | Rates 4.9% 10Y | - | n/a | Most bearish: death cross, ADX 30; rally failed at 278. **Put watch** on a failed bounce at 265-269.5; invalidated by a close above 270. |
| XLK | neutral | 12-14 (thesis 12-10) | AI | Semis/NVDA scandal | MU 12-17 | n/a | Weakest RS (-2.5pp), 12% under its 50d. No long. |
| XLF | positive | 12-14 (thesis 12-03, stale) | Rates/NII | Credit-card rate cap | - | n/a | Chart disagrees: RSI 32, below the lower BB, under the 200d. Watch only. |
| XLE | neutral | 12-14 (thesis 11-18, stale) | Oil/Iran headlines | Crude falling | - | n/a | Broke its 200d on 12-11 on heavy volume. Put watch on a failed retest of 59.3-60.1. |
| XLV | neutral | 12-14 | Defensive | - | - | n/a | Only ETF above its 200d, best RS (+2.0pp). Long needs a hold of 176.7-178.4 and a close above 182.4. |
| NVDA | neutral | 12-14 (prices 12-11, stale) | Q3 rev +103% | Probes, material weakness, China halt | Lutnick 12-17 | 2027-02-24 | Strong downtrend (ADX 45), oversold. No long; put only on a failed bounce at 133-141. |
| MSFT | positive | 12-14 | Azure +48%, RPO $677B | Outages, capex/FCF | EU Data Act 1-12 | 2027-01-27 | Lost the 200d (447) on 12-10; RSI 29. Conditional long only on a close above about 447. |
| AAPL | neutral | 12-14 | $136B FCF | GM squeeze, 37x P/E | OpenAI counterclaims 12-18 | 2027-01-28 | Pullback in an uptrend; watch 325 support. |
| ANET | positive | 12-14 (thesis 12-14) | Q3 rev +58.5%; 2027 guide ~$18.5B | Customer concentration, Broadcom, AI selloff | Q4 vs $3.90-4.00B guide | 2027-02-09 | Above all MAs, best RS of the stocks (+3.8pp); failed breakout at 204-205 on 12-14. **Shortlist.** |
| ORCL | neutral | 12-14 | OCI +146% | FCF -$24.4B, record CDS, RPO fell | VA reports 12-21 | not available yet (March 2027 per thesis) | Gap straight into 109-112 resistance inside a downtrend. Don't chase. |
| ARM | positive | 12-14 (thesis 12-10, stale) | AGI CPU | Short report, 76x P/E | - | 2027-02-03 | Down 65% from high; bounce sits under 165-167. Watch only. |

## Shortlist
1. **ANET** (190.56 Robinhood 09:39 ET): the only name with a supportive Tauric view, price above all MAs, positive RS, and no earnings within 5 days.
- MSFT is conditional (needs a close above 447). It is not actionable today.
- Put watch, not actionable today: IWM (bounce to 265-269.5), XLE (59.3-60.1), NVDA (133-141).
