# Changelog

## 2.70 – 2026-10-09
- New **Engulfing rule** input. The default is now *Close beyond previous candle's open*: the candle only needs to close past the previous candle's open, wherever it opened. The old strict *body engulfs body* rule is still available. Fixes missed patterns where the engulfing candle opened slightly inside the previous body.

## 2.60
- Scrolling is now flicker-free. Panel objects are updated in place instead of being deleted and recreated on every scroll step. Rows are mapped by screen slot.

## 2.50
- Clicking a row opens the symbol/timeframe in a **new chart window**, or brings an existing chart to the front. Removed the "switch this chart" option.

## 2.40
- Added the **Ago** column: time since the pattern candle closed, in broker server time.

## 2.30
- The list is **scrollable**: mouse wheel, ▲ ▼ buttons, and page-click on the scrollbar track. A `Rows visible at once` input replaces `Max rows`. The scroll position is kept across re-initialisation.

## 2.20
- The list is sorted **newest first** by candle close time, instead of highest timeframe first.

## 2.10
- Added the **H3** timeframe.

## 2.00
- Added **bullish** engulfing and bullish outside bars, plus `Show bullish` / `Show bearish` inputs and bull/bear colours.
- Renamed from `BearishPatternScanner` to **EngulfingOutsideScanner**.

## 1.00
- First version, `BearishPatternScanner`: bearish engulfing (body engulfs body) and bearish outside bars on the last closed candle, across Market Watch symbols on H2, H4, H6, H8, H12, D1 and W1. On-chart panel, click to open, popup/push alerts.
