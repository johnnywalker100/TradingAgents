# AAPL equity research, 2026-12-10 (Thu)

Role: Equity Research. Research only, paper mode. No Robinhood or order tool was called.
Live price from the main session: **350.94** (Robinhood, 14:50Z) vs the 12-09 close of 352.27. Tauric report and thesis were already pulled in `02-sweep-stocks.md`.
Tauric's stance is **neutral** ("hold, not a buy"; 12-month view -5% to +10%), which is **Tauric's opinion**.

## Results and estimates
- FQ4 FY26 (Sep quarter): revenue $114.48B vs $113.36B estimate; EPS $2.10 vs $1.98 (247wallst 12-10, art_2zGU).
- FY26: revenue $478.8B (+15.1%), EPS $8.98, buybacks $86.4B, dividends $15.7B (247wallst 12-10, art_2zGU).
- Services: record $31.57B (Tauric thesis), about 76% gross margin.
- Dec-quarter guidance: **revenue +7-10%, gross margin 45-46%** (down from 47.9%). CEO John Ternus calls memory pricing "unprecedented", and iPhone Duo supply is constrained (art_2zGU; macdailynews 12-08, art_2xdj).
- UBS sees December-quarter iPhone revenue of about $95B (+12%, a record) (bgr 12-07, art_2vMO).
- FY27 consensus EPS is about $9.43 (+5%) (Barron's via macdailynews, art_2xdj).
- Next earnings: 2027-01-28 (Tauric calendar). Outside the window.

## Valuation (Tauric `get_security_analyst`, refreshed 12-10 03:08Z)
- Trailing EPS 9.10 and forward EPS 10.5729. At 350.94 that is **~38.6x trailing and ~33.2x forward** (computed).
- Barron's: 36x next-twelve-months EPS, about 50% above the 10-year average of about 24x. On 11-27 the multiple reached 37.3x, the highest since 2007 (art_2xdj).

## Analysts (Tauric `get_security_analyst`, 12-10 03:08Z)
- Consensus **buy**: 6 strong buy, 20 buy, 12 hold, 3 sell, 3 strong sell (44 ratings, 38 targets).
- Targets: **mean 348.62 (-0.7% vs 350.94)**, median 360 (+2.6%), high 425, low 250 (computed).
- Recent actions:
  - Morgan Stanley raised its target to $373 from $350, Overweight (12-07, art_2vOG).
  - Evercore ISI is Outperform with a $380 target and calls AAPL a "Tech Super Staple" (12-08, art_2xdj).
  - 24/7 Wall St. has a $402 target (12-10).
  - Wedbush (Ives) calls it a "safety name in a storm" (12-04, art_2sKi).

## Insiders (Tauric `list_security_insider_transactions`, coverage complete through 2026-12-03)
- **COO Sabih Khan** sold 55,000 shares on 11-25 (about $349.38) and 55,000 on 11-27 (about $356.26). That is about **$38.8M (computed), not under a 10b5-1 plan**. He still owns about 1.01M shares.
- **Director Arthur Levinson** sold 90,000 shares on 11-16 (about $352-353), about **$31.8M (computed), not under a 10b5-1 plan**, and gifted 50,000 shares. He still owns about 3.56M shares.
- **GC Jennifer Newstead** sells about 2,400 shares weekly under a 10b5-1 plan (11-03 to 12-01).
- (Inference) The discretionary sales near the 52-week high (356-358) are a mild negative signal on near-term upside. They are not large relative to holdings.

## News (Tauric `list_news`, since 11-26)
- No company-specific catalyst. The items are year-to-date recaps (AAPL +27-30% YTD, the best of the Mag 7), the App Store chart, the post-quantum P-256 certificate deadline (neutral), and Omdia's report that Apple wearables fell 10% y/y in Q3 (t3 12-10, art_2zIM).
- On 11-30, AAPL was used as a funding source in a rotation into AI and chip names (CNBC, art_2mRI). (Inference) A risk-on rotation into AI (AVGO today) can weigh on AAPL as a defensive.
- Event risk in the window: the answer to OpenAI's counterclaims is due **12-18** (Tauric thesis), and the shutdown deadline is 12-11.

## Price context (02-sweep-stocks.md)
- AAPL is in a tight 346-359 range: support 345.87 (12-04), resistance **358.54** (11-27, 52-week closing high).
- It is above all moving averages (SMA20 351.87, SMA50 345.47, SMA200 307.88).
- ADX is 7.4 (no trend) and RSI 53.

## Verdict for a 1-4 week long
**Neutral.** Quality and relative strength are real: it has been the defensive leader all year with a strong capital return. But:
- the price sits at the mean analyst target;
- the stock trades at about 33x forward EPS, against only about 5% FY27 EPS growth;
- gross-margin guidance is down on memory costs;
- the COO and a director made non-plan sales near the highs;
- Tauric itself is neutral.

There is no catalyst in the window to push it through 358.54. Reward to resistance from 350.94 is about +2.2%, against about -1.4% to support (computed), so it is a range trade at best.

- **Entry only on** a daily close above **358.54** (a range breakout and a new closing high).
- **Invalidation:** a daily close below **345.87** (12-04 low and SMA50, about 345.5).

Tauric requests used for AAPL: `get_security_analyst`, `list_news` x2, `list_security_insider_transactions` (4).
