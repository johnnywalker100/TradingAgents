# AVGO risk analysis, 2026-12-10 (Thu, post-earnings gap day)

Research only (paper mode). No Robinhood tool was called; no order placed, reviewed, changed or cancelled.
Question: is AVGO a good 1-4 week long swing entry today (last 344.02, +8.7% on FQ4 beat/raise), and what makes it lose?

**Sources**
- Daily bars: Tauric `get_security_history` AVGO 2025-12-10..2026-12-09 (251 bars, split_dividend_adjusted, `stale:false`,
  12-09 bar `unsettled`), saved as `raw/risk-bars-AVGO.csv`; SPY as in `SHOP-risk.md`.
- Live: 344.02 (Robinhood 14:50Z, per brief) = **+8.74%** vs 12-09 close 316.37.
- Balance sheet: Tauric `list_security_financials` balance_sheet quarterly, 10-Q for quarter ended 2026-08-02
  (accession 0001730168-26-000080, accepted 2026-09-09). The FQ4 10-K is not in the data yet.
- News (Tauric): `list_news` security:AVGO since 12-09 20:00Z (art_2zHL seekingalpha 12-10, art_2zAs aol 12-10, art_2zEa CNBC 12-10);
  `search_news`: art_22JE (ibtimes 11-13, Redburn downgrade, $43B backstop), art_1Zcw (11-11), art_2iM4 (fool 11-25),
  art_1Qj2 (Fortune 11-04), art_2m32 (aol 11-29, Alphabet TPU 8i cut), art_25Tx (11-16), art_2cus/art_2cy0/art_2dD8 (11-19/20,
  Anthropic IPO days), art_2zpS (Epoch 12-10) and art_2yCS (CNBC 12-09) on NDAA chip export controls.
- Earnings reaction days inferred from bars/news (not from a Tauric calendar; the earnings field is `temporarily_unavailable`):
  2025-12-12, 2026-03-05, 2026-06-04, 2026-09-03, and today. Next print ~March 2027 (inference).
- Computation: `python3 -I` in `/tmp/claude-0/risk1210/`.

## 1. Price risk (window 2025-12-10..2026-12-09)

| Measure | Value | Note |
|---|---:|---|
| Vol, annualized 20d / 60d / 1y | **71.8%** / 59.0% / 50.0% | short-term vol far above its year: hot regime |
| 1-day 95% VaR / ES | **-4.77% / -7.67%** | 99% VaR **-10.94%**; ex-earnings -4.59% / -6.55% |
| Beta vs SPY 1y / 60d | **2.12** (se 0.16, corr 0.64) / 2.15 (se 0.26, corr 0.74) | highest of the three |
| Largest down days | -12.6% (06-04 earn), **-12.2% (11-20, non-earn)**, -11.4% (2025-12-12 earn), **-10.4% (11-05, non-earn)**, -7.9% (06-05) | two non-earnings -10%+ days in the last 6 weeks |
| Largest down gaps | -14.7% (06-04 earn), -6.5% (12-12 earn), -4.7% (11-25), -4.7% (12-04), -4.3% (04-28) | ex-earnings worst -4.7%; 13 gaps <= -3% |
| Max drawdown | **-39.3%**, 479.94 (2026-06-02) -> 291.53 (2026-11-05) | **not recovered** (-34% from high at 12-09) |
| 1y return / Sortino / Calmar | -23.0% / -0.72 / -0.59 | |
| 20-session ret 5th pct / median / worst | -13.6% / -1.5% / -24.7% | |
| Touch prob. within 20 sessions | -3% 87%, -5% 81%, **-7% 66%**, -10% 41% | |
| ATR14 (simple) | 18.99 = 5.5% of 344 | 7% stop = 1.27 ATR |

**7%-stop simulation** (as in SHOP file):

| Scenario | Stop first | Target first | Gap-through-stop | Worst fill | EV/trade |
|---|---:|---:|---:|---:|---:|
| -7% / +7%, all (n=241) | 50% | 44% | 7.9% | -15.1% | -0.60% |
| -7% / +7%, no earnings (n=179) | 49% | 44% | **7.3%** | -8.9% | -0.43% |
| -7% / +15%, no earnings | 62% | 12% | 8.4% | -8.9% | -1.94% |

**Post-earnings drift this year (the key finding).** After each of the four prior prints, the next 20 sessions were negative:

| Reaction day | Day move | Next 20 sessions | Lowest low vs reaction close |
|---|---:|---:|---:|
| 2025-12-12 | -11.4% | -1.3% | -10.7% |
| 2026-03-05 | **+4.8%** | -5.3% | -12.7% |
| 2026-06-04 | -12.6% | -10.6% | -14.8% |
| 2026-09-03 | -2.7% | -0.4% | -6.0% |

Opening gaps >= +5% (n=5): 20-session lows were +0.2%, -25.0%, -5.3%, -19.5%, -11.3% below the gap-day close; 3 of 5 went past -10%.
Small samples. They describe this year's tape, not a law, but every one of them argues against chasing the gap.

## 2. Balance sheet and off-balance-sheet risk (10-Q, quarter ended 2026-08-02)
- Cash $23.98B vs total debt **$59.42B** ($2.25B current + $57.17B noncurrent): net debt ~$35B. Current ratio 2.5x ($52.2B / $20.8B).
  Goodwill $97.8B + intangibles $26.3B = 66% of total assets ($188.1B). Equity $99.7B.
- Off balance sheet (news, not the statement): **residual-value support up to ~$43B** on the $63B Anthropic rack-lease SPV and
  a second backstop with Apollo up to **$29B** (combined up to $72B, art_22JE 11-13); up to **$42B convertible notes** facility to
  Anthropic at 9%/13% (art_1Qj2, art_2iM4); Anthropic lease commitments to Broadcom $161.2B (art_1Zcw); $1B Anthropic IPO stake.
- Read: solvency is not the 1-4 week risk; **sentiment linkage to Anthropic's stock and AI-financing headlines is**. The -12.2% day on
  11-20 coincided with Anthropic's second trading day (-13%, near its $83 IPO price, art_2dD8) and a broad AI-chip selloff (inference on cause).

## 3. Top 3 ways the trade loses

| # | Path | Likelihood (1-4 wk) | Early warning |
|---|---|---|---|
| 1 | **Gap fade back to 316-320**: the 7% stop (319.94 from 344.02) sits only $3.6 above the pre-gap close (316.37). A half-fill reaches 330; a full fill is the stop. Overhead: Ichimoku 343-350, 345.22 (11-11), 354.05 (11-18), 200-SMA 366.2 (sweep). This year's post-earnings pattern is a fade every time. | **High, ~50%+** (sim stop-first 49% no-earnings; post-earnings 4/4 negative; inference) | close today below ~335 (gives back >1/3 of the gap); failure to close above 345-350; a red day on heavy volume this week |
| 2 | **AI-financing/Anthropic contagion**: ANT below its $83 IPO price, AI-lease/SPV credit headlines (Fed FSR flagged $1T+ unstarted DC leases), Hock Tan's "only ~60% of 40 sites online" (art_2zAs), Alphabet TPU 8i cut (art_2m32); **Anthropic joins Nasdaq-100 on 12-21** (index funds buying ANT may sell other holdings: inference), quad witching 12-18. | Moderate, 30-40% (inference; two -10% non-earnings days in 6 weeks) | ANT stock < $83; AI-credit spreads (CoreWeave/Oracle bond yields) widening; NVDA new lows |
| 3 | **Macro/regulatory beta 2.1**: NDAA chip export controls (House/Senate identical language, vote pending, art_2yCS), shutdown deadline Fri 12-11, 10Y ~5%, more hikes priced. A 2% SPY drop maps to ~-4.3% in AVGO. | Moderate (inference) | NDAA passage with broadened scope; SPY < 714.5 (12-09 low); 10Y > 5.05% |

**Gap-through-stop probability:** ~7-8% per 20-session window (15% of stop-outs), worst non-earnings fill -8.9%; the highest of the three.
Conditional on a 1-share-equivalent stake, worst realistic fill ~-9% to -10% (inference; 99% 1-day VaR -10.9%).

**What the data cannot speak to:** AVGO's China revenue share (export-control sensitivity); the FQ4 10-K numbers and any change in the
backstop terms; insider sales (not fetched); whether Robinhood accepts a **fractional limit order** (rules require limits; at $344 a
$250 cap means ~0.72 share, so the main session must confirm the order type in the review step).

## 4. Dollar risk (cap $250 -> ~0.72 share at 344.02)
- 7% stop 319.94 -> risk ~$17.3; at a -8.9% gap fill ~$22; 1-day ES (-7.67%) ~$19. A whole share ($344) breaks the $250 cap.

## 5. Verdict
**UNACCEPTABLE today (chasing the gap); MARGINAL later.** Hot vol (20d 72%), beta 2.1, a stop that equals a gap fill, every 2026
print followed by a 6-15% drawdown within 20 sessions, and live contagion channels (Anthropic, AI financing, export controls). Revisit only on a
pullback that holds above ~325-330 for 2-3 sessions, or a close above the 200-SMA (~366) with the stop set at 0.93 x fill,
fractional limit order confirmed, and no other high-beta AI/growth position (SHOP) held at the same time.
