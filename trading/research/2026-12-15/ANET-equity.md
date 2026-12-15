# ANET (Arista Networks): Equity Research, 2026-12-15

Question: is ~190.5 today a good 1-4 week long swing entry after the 12-14 gap to 204.05 that reversed to close 189.23? Where is it invalidated? Plan under review: entry 188-192, stop 182 (close basis), targets 204-205, then 212-217.

Research only. No orders placed and no Robinhood tools called.

Sources:
- Saved raw files in `raw/`: `ANET-get_security_research.json` (Tauric AI report, data_session 2026-12-14, generated 2026-12-15 09:44Z, stance **positive**, 12-month horizon), `ANET-get_security_thesis.json` (Tauric AI thesis rv_09b68751, generated 2026-12-14 08:21Z, which is before the 12-14 session) and `ANET-get_security_calendar.json`.
- `02-sweep-stocks.md` and `01-market.md` in this folder.
- Live Tauric calls today: `get_security_analyst`, `list_security_insider_transactions` (codes P,S from 2026-09-16) and `list_news` x2 (security:ANET, collapse=story).

Tauric's report and thesis are Tauric AI's opinion, not data. "Computed" marks my own arithmetic on the values cited.

## Results (as filed, via the Tauric report)

| Item | Value | Period / source |
|---|---|---|
| Revenue | $3.66B, +58.5% y/y (vs $2.31B) | Q3 2026 (qtr ended 2026-09-30), Tauric report from the filed statements |
| Net income / diluted EPS | $1.56B / $1.22 | Q3 2026, same |
| Net margin / op margin | 42.7% / ~45% (vs ~42% a year earlier) | Q3 2026, fool.com 12-11 / 12-02, cited in the report |
| TTM revenue / net income | $11.9B / $4.8B | TTM to 2026-09-30, filed |
| TTM op cash flow | $5.2B; 9M OCF $3.98B, +27.9% y/y; 9M capex $184.9M | to 2026-09-30, filed |
| Cash and securities / debt | ~$14.4B / none | Q3 2026, aol.com 2026-12-11 |
| Current ratio | 3.29 ($22.13B / $6.72B) | 2026-09-30, Tauric computed |
| Deferred revenue | ~$6.8B | aol.com 2026-12-10 (art_2zO1) |
| Buybacks | TTM $620.1M; FY25 $1.6B; $2B program | filed; seekingalpha 2026-12-14 |

## Guidance and estimates

- **Q4 2026 guide:** $3.90-4.00B (thesis; aol/247wallst 2026-12-11). **FY26 guide:** $13.3B (+48%). **FY27 initial target:** ~$18.5B (+38-40%). **AI revenue:** expected to double to $7B in 2027. **Etherlink:** >100 customers in 2026, and >10 GW of AI data-center capacity deployed by end-2027 (Nov 3 call, per aol 2026-12-11).
- **Next earnings:** 2027-02-09 (Tauric calendar). The Q4 consensus is EPS $1.2875 and revenue $3.973B, near the top of the guide range. Revenue would be +8.6% q/q vs Q3's $3.66B (computed). No earnings fall inside a 1-4 week hold.
- **Forward EPS:** $6.037; trailing EPS $3.73 (Tauric `get_security_analyst`, 2026-12-15).

## Valuation (computed at ~190.5)

- Trailing P/E is 51.1x and forward P/E 31.6x (computed from the Tauric EPS figures above). The market value was ~$239B at the 12-14 close (Tauric computed).
- Press figures for forward P/E disagree: 30x (247wallst 12-11), 33x (aol 12-11) and 46x (fool 12-08). I treat the 31.6x computed figure as the reference.
- ANET is 12.7% below its 52-week closing high of 216.74 (2026-10-09) and 62.9% above its 52-week closing low of 116.13 (2026-03-30), as of the 12-14 close (Tauric report).

## Analyst consensus (Tauric `get_security_analyst`, fetched 2026-12-15; the report dates the same data "as of 2026-12-09")

- Consensus: **strong_buy**. Of 30 ratings, 9 are strong buy and 21 buy, with 0 hold, 0 sell and 0 strong sell. 29 analysts give targets.
- Price targets, with upside from 190.5 (computed):

| Target | Price | Upside |
|---|---|---|
| Mean | $249.30 | +30.9% |
| Median | $245.00 | +28.6% |
| High | $305.00 | — |
| Low | $201.73 | +5.9% |

  Even the lowest target is above the stock.
- **JP Morgan added ANET to its Analyst Focus List** (seekingalpha, published 2026-12-14 13:48Z, before the open; art_2DnJ). JPM cited technical leadership, a scale-up opportunity, and enterprise/inference/agentic-AI estimate-revision potential. It also said the valuation is below its historical average. The same summary cites "a $2B buyback and insider purchases as evidence of confidence". Tauric's Form 4 data shows **no** ANET open-market purchases (see below), so the insider-purchase line probably refers to Coherent, the other name in the note. This is my inference.

## Insider activity (Tauric `list_security_insider_transactions`, codes P,S, coverage through 2026-12-14)

- **90 days to 2026-12-15** (Tauric report aggregate): 229 open-market sales by 8 insiders, 4,262,034 shares, $832.4M. 228 of these were under Rule 10b5-1 plans. There were zero open-market purchases.
- **Most recent prints:** CEO Jayshree Ullal's trusts for her children sold on 2026-12-03 (Form 4 accession 0001596532-26-000323, filed 2026-12-07). Each child trust sold ~194k shares at weighted average prices from $199.21 to $204.30.
  - The sales ran under a 10b5-1 plan adopted 2025-11-14.
  - The Tauric report lists the CEO's largest 12-03 line as 311,277 shares at $201.55 ($62.7M).
- **Since then:** the first page (newest first) shows nothing after 12-03 through coverage end 12-14.
- **Read:** the selling is planned and does not signal a view. Still, it has been steady supply in the ~199-212 zone (10-06 at ~$212; 12-03 at $199-204). That zone overlaps the swing targets. This is my inference.

## News and what drove 12-14 (Tauric `list_news`, 2026-12-05 to 12-15)

- **Gap up (+6.8% open, to a 204.05 high).** The only ANET-specific item on 12-14 is the JPM Analyst Focus List addition, published at 13:48Z, before the open. It is the plausible catalyst. Tauric does not attribute the gap; this is my inference.
- **Reversal to 189.23.** No ANET-specific negative news appears on 12-14 or 12-15; the 12-14..12-15 query returned only the JPM item. The fade matches the tape:
  - Per `01-market.md`, SPY traded ~705 early on 12-14 but closed 697.43, so the market-wide bounce failed.
  - The high also reached the 12-03 high (204.66). The CEO's 10b5-1 sales were at $199-204 that day.
  - Volume was 6.4M, below average (PVO -7.7; Tauric report).
  - My read is an analyst-driven gap sold into overhead supply on a risk-off day, not a fundamental break (inference).
- **Background news, all bullish or mixed and none new on fundamentals:**
  - Dell'Oro: AI back-end Ethernet sales more than doubled in Q3, and ANET gained 2pp of share to rank 3rd behind Celestica and NVIDIA (digitaljournal 12-11).
  - The Ethernet switch market reached $22.3B in Q3, +51.4% (infotechlead 12-13).
  - Several "growth at a reasonable price" pieces ran (aol, 12-11).
  - Fool's 12-11 comparison picked CRM over ANET on valuation.
- **Today (12-15):** the AI-infrastructure bid is back after ORCL's FQ2 (ORCL +10.5% and ARM +6.6% per `01-market.md`). That helps ANET's two largest customers' capex narrative (Microsoft and Meta per aol 12-11; ORCL capex guide of $90-95B reaffirmed).

## Risks (Tauric thesis, with my weighting)

- Customer concentration: 26% and 16% of 2025 revenue (fool 12-11). This is the main fundamental tail risk, but there is no dated catalyst in the window.
- Broadcom silicon dependence, and competition from NVIDIA Spectrum-X and Celestica.
- AI-trade beta: ANET fell 11.57% on 2026-11-20 in the AI selloff (thesis); beta is 1.60 (247wallst 12-11).
- Rates and financing: the Fed hiked on 12-9 to 4.00-4.25%; the 10Y was 4.88% (12-11); data-center project bond spreads widened 118bp over 3 months (fool 12-10).
- Macro headlines in the window: the US-China truce expires Jan 10 and Hawley's "No AI Chips to China Act" (both per `01-market.md`).

## Equity-side view on the 1-4 week entry

**Fundamentals: supportive, and nothing in them argues against the long.**
- No ANET-specific negative news explains the 12-14 reversal.
- Estimates point up: Q4 consensus sits at the top of the guide, there is a fresh JPM focus-list add, and all 30 ratings are buy or better.
- The forward P/E of ~31.6x is not stretched for +38-40% guided growth.
- No earnings fall in the window; the next report is 2027-02-09.

**Headwinds, all supply- or tape-driven rather than fundamental:**
- Steady 10b5-1 insider selling sits in the 199-212 zone.
- The broader market is risk-off (`01-market.md`).
- 12-14 showed that buyers do not yet hold the 204-205 area.

**The plan:**
- Entry at 188-192 with a 182 close-basis stop is reasonable from the equity side.
- From 190.5, the risk to 182 is -4.5%. The first target at 204.5 is +7.3% and the second at 214.5 is +12.6% (computed).
- I would size small, in line with the market regime.
- I would take partial profits at 201-205, where both insider supply and the 12-03/12-14 highs sit.
- Treat 212-217 as a stretch target that needs a daily close above 205.

**Invalidation:**
- *Technical:* a daily close below 182, which sits below the 12-11 low of 184.59 and the 20d/50d SMAs of 186.5-187.6 (`02-sweep-stocks.md`). A close below ~186 is an early warning.
- *Equity-side:* any of these is grounds to exit or stand aside regardless of price:
  - a cut to the hyperscaler or ORCL capex narrative;
  - a downgrade, or a target cut below ~190;
  - news on a large-customer order slowdown;
  - an 8-K changing guidance.

**Conviction:** moderate. The fundamentals and Street support are strong. The near-term tape and the overhead supply limit the upside in a 1-4 week window.

## Tauric usage (this agent)

- Calls: 4. These were `get_security_analyst` x1, `list_security_insider_transactions` x1 and `list_news` x2.
- Rate-limit rejections: 0. Retries: 0. Given up: none.
- `list_security_filings` and `get_news_article` were not needed. The report already covers the filings, and the news summaries were enough.
