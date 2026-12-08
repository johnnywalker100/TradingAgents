# SHOP macro view, 2026-12-08 (Tue)

Role: Macro Strategy. Research only (paper mode). No Robinhood or order tool was called.
Question: is SHOP a good 1-4 week long swing entry today on the macro backdrop, and where is it invalidated?
This updates `2026-12-07/SHOP-macro.md`; the consumer tables, BFCM data and SHOP's event-day history are there and are
not repeated. Every figure carries its period, when it became known, and its source. **[inference]** marks my reasoning.

## 1. What changed since yesterday

| Item | 12-07 read | 12-08 read | Source |
|---|---|---|---|
| SHOP price | 154.73 intraday (+9%), closed 147.02 (high 156.24) | 151.69 (+3.2%), day range 146.20-151.93 | Tauric `get_quotes` 14:51Z; 02-sweep-stocks.md |
| 10Y yield | ~5.01% live | 4.985% live (-1.9bp; day range 4.977-5.012) | `series:us.treasury.yield_index.10y`, 14:36Z |
| 10Y CMT, latest settled | 5.08% (12-03) | 5.01% (12-04, known 12-07 21:30Z) | `series:us.treasury.cmt_yield.10y` |
| 10Y breakeven | 2.11% (12-04) | 2.12% (12-07, known 12-07 22:31Z) | `series:us.inflation.breakeven.10y` |
| Real 10Y | ~2.97% | **~2.87%** [inference: 4.985 live minus 2.12; Tauric `real_yield` null, `temporarily_unavailable`] | `get_tips_breakevens` |
| MOVE | 94.88 | 95.81 (+1.7%; 52w 55.77-115.02) | `get_rate_market_indicators`, 14:32Z |
| Sector rotation | risk-off | **risk-on**, spread 2.63 pt: XLK +1.95%, XLC +1.60%, XLE +0.10% lead; XLI, XLB, XLU lag | `get_equity_sector_rotation`, 14:50Z |
| XLY (consumer discretionary) | -1.63% | -0.12% (117.19) | `get_quotes` 14:51Z |
| QQQ | below 50d/200d | 651.72 (+1.17%), still below its 50d per 01-market.md | `get_quotes` 14:51Z |
| DXY | 104.68 | 104.76 (+0.11%; 52w high 105.31) | `series:global.fx_index.us_dollar`, 14:41Z |
| USD/CAD | n/a | 1.4268 (52w 1.3484-1.4374) | `fx:USDCAD`, 14:51Z |

10Y path (CMT, `series:us.treasury.cmt_yield.10y`): 5.12 (11-16) -> 4.85 (11-25, low) -> 5.06-5.08 (12-01 to 12-03) ->
5.01 (12-04) -> ~4.99 live today. **[inference]** The 10Y has been pinned in a 4.85-5.12 band for three weeks; 5.0% is
the pivot. SHOP's 11-25 low area lines up with the 10Y's 11-25 low, its best stretch, which is consistent with SHOP
trading as a duration asset.

## 2. Inflation data into CPI (Thu 12-10, 08:30 ET)

Computed from Tauric `get_series_observations` (index levels; Oct known 2026-11-10 13:49Z, Sep known 2026-10-14):

| m/m | Jun | Jul | Aug | Sep | Oct |
|---|---:|---:|---:|---:|---:|
| Core CPI (`us.cpi.core.sa`) | -0.02% | 0.22% | 0.29% | 0.34% | 0.30% |
| Headline CPI (`us.cpi.all_items.sa`) | | | 0.40% | 0.65% | 0.35% |

- Core CPI 3-month annualized (Jul-Oct): **3.7%**; headline **5.7%** [computed]. Core is re-accelerating from the summer.
- Core PCE 3.26% y/y, headline PCE 3.84% y/y (Oct, known 11-25; 12-07 file). November PCE is due 12-23 (art_2va3).
- **November CPI forecasts (dated):**
  - Goldman: headline -0.18% m/m, core +0.16%, core y/y 2.84% (zerohedge, 2026-12-07, art_2vMa).
  - Deutsche Bank: headline -0.15%, core +0.22% (same article).
  - BofA: headline -0.1% m/m (3.7% y/y), core "sticky" at +0.3% (CNBC, 2026-12-08, art_2wsE).
  - Street: "0.1% easing" on falling oil (CNBC, 2026-12-04, art_2tys).
- **[inference]** Headline is set up to print soft because of energy. Core forecasts span 0.16-0.30, so the surprise
  risk is two-sided and sits in core. A core print at or below 0.2 would be the first sub-0.25 core since July.

## 3. Fed, Wed 12-09 (14:00 ET, Warsh presser 14:30)

- Pricing: 25bp hike to 4.00-4.25% is 95% priced (CME FedWatch via art_2wJI, 2026-12-08 12:01Z; art_2wsE). Futures
  price a further 50bp by the 2027-04-28 meeting with 78% aggregate probability (art_2wJI). Read as prices, not forecasts.
- Expectations for the dots: about two more hikes in 2027 (livemint 2026-12-06, art_2v2g); DB sees the dot plot
  "signaling further tightening is likely in 2027" with a 50bp baseline early 2027 (art_2vMa, art_2wsE).
- Hawkish marker named by the market: a **median 2027 dot of 4.9% or higher** "could strengthen the USD and pressure
  the Nasdaq 100" (art_2wJI, 2026-12-08).
- Dovish pull: November payrolls -6k (known 12-04); Trump said he would be "unhappy" with a hike (art_2wM7, 12-08)
  and is urging cuts (art_2whF, 12-07). October vote was 10-2 with two dissents *for* a hike (art_2va3).
- Global tightening backdrop: BoC (81%) and RBNZ (89%) hikes priced this week (art_2vMa); RBA held at 4.85% after five
  hikes (art_2wM7); BoJ expected to hike (01-market.md).

## 4. SHOP-specific macro channels

**Rates (dominant).** SHOP trades at ~87x P/E and ~65x FCF (Tauric thesis, per 12-07 file). Real 10Y ~2.9% is a heavy
discount rate. In this cycle SHOP fell -2.28% and -3.58% on the last two CPI days and -6.68% in the week after the
11-10 CPI (12-07 file, Tauric `get_security_history`). **[inference]** SHOP's 1-4 week path is mostly a function of
whether the 10Y breaks out of the 4.85-5.12 band, and in which direction, after 12-09/12-10.

**Consumer / holiday.** Dated updates since yesterday's file:
- NRF Nov-Dec +4.2% to $1.013T; Visa +4.5% nominal but only **+1.1% real** with holiday goods prices +3.4%
  (hpj.com, 2026-12-07, art_2vWs).
- Mastercard SpendingPulse forecast Nov 1-Dec 24: retail ex autos/fuel +5.5%, **online +11%**, in-store +3.6%; Adobe
  BNPL $21.3B, +6.6% (wokv.com, 2026-12-07, art_2vY6).
- **[inference]** Real holiday spending is thin, but the online share is growing ~3x faster than stores. That favors
  SHOP's GMV over the average retailer. Shopify's own BFCM (+24%, $18.1B, 12-06) is already in the price.
- November retail sales land mid-December, inside the swing window (exact date not checked).

**USD.** DXY 104.76 is within 0.5% of its 52-week high 105.31 (14:41Z); USD/CAD 1.4268 near its 52w high 1.4374;
EUR/USD 1.0843 (-0.26%, art_2wM7). **[inference]** Mixed for SHOP: a strong USD trims translated GMV from
non-US merchants (17% of BFCM orders were cross-border), while a weak CAD lowers Shopify's Canadian cost base in USD
terms. A hawkish dot plot would push DXY through 105.3, which is the version that hurts (via rates more than FX).

**Tariffs / de minimis.** No new de minimis action found in Tauric news since 11-20. Dated items:
- Section 301 tariffs proposed on dozens of countries: up to 20% on some China imports (40% if the truce is breached),
  similar rates for the EU, Vietnam, Taiwan, India, Korea; public comment first, not stacked on 232 duties (2026-11-25,
  art_2je7). Hearings from 2027-01-25 (12-07 file), outside the window. US-China truce expires 2027-01-10.
- Shoppers receiving surprise duty bills from carriers on small overseas parcels (Etsy example), arriving Jan-Feb
  (2026-12-02, art_2q7j). **[inference]** Small-parcel duties are still being collected, a friction for cross-border
  merchants on SHOP, but it is a known, ongoing headwind rather than a new shock in the window.
- IEEPA tariffs were struck down in Feb 2026, with ~$166B of refunds ordered (art_2ltk, 2026-11-28); retailers used
  some to cut prices. **[inference]** Mild tailwind to goods prices and volumes this season.

**Politics.** Shutdown deadline Fri 12-11 (shutdown from Sat 12-12); the sticking points are Iran-war funding limits
and defense, and "a narrow funding extension into March" is seen as most likely (art_2wfX, 2026-12-08; art_2wbI,
art_2vGq). **[inference]** Low direct effect on SHOP; matters only if it adds to a risk-off tape.

## 5. Scenarios for 12-09 / 12-10 (market read, not probabilities)

| Scenario | Fed 12-09 | CPI core 12-10 | Rates tell | SHOP read [inference] |
|---|---|---|---|---|
| Hawkish | median 2027 dot >= 4.9% (3+ hikes) or 50bp | >= 0.3-0.4% | 10Y > 5.10, MOVE > 105, DXY > 105.3 | -4% to -8% over 1-3 sessions, consistent with prior CPI days; back to 140-143 |
| Base | 25bp, ~2 hikes in 2027 dots | 0.2-0.3% | 10Y 4.92-5.05 | range 145-157; resistance 152.5-156.2 decides |
| Dovish | 25bp with "data-dependent pause" tone, dots <= 1 more | <= 0.2% (GS 0.16) | 10Y < 4.90, MOVE < 90 | breakout through 156.2; 162-168 reachable in 1-4 weeks |

## 6. Verdict

**SHOP: Conditional. Not today on macro grounds; reconsider after CPI on 12-10.**

- Today's macro improved at the margin (risk-on rotation, 10Y under 5%, soft headline-CPI consensus), but SHOP has
  bounced +3.2% straight into 152.5-156.2 resistance a day before the two events it has reacted worst to this cycle.
  **[inference]** Buying at ~151.7 pays up for a dovish outcome that is not priced in rates yet (78% odds of 50bp more
  by April 2027).
- **Entry (macro conditions):** after the 12-10 CPI, buy 146-150 *if* the 10Y holds at or below ~5.00% and core CPI is
  at or below 0.25%; or a daily close above 156.2 with the 10Y below 4.95% (breakout entry).
- **Invalidation:** price, a daily close below 140.9 (SMA20; 02-sweep-stocks.md). Macro, the 10Y CMT closing above
  5.10-5.15% (top of the 3-week band) or MOVE above ~105-110, or a median 2027 dot at 4.9% or higher.
- **Target:** 162-168 [inference: above the 12-07 high 156.24, below the Tauric-cited mean target $176.78].
