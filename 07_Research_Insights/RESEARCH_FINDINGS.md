# Research findings and model review

## Executive summary

The five-company sample produces an average DCF-implied gap of -68.65% versus the consolidated workbook's reference prices. All five DCF estimates are below those prices, but the results are assumption-dependent, not investment recommendations. The reported DCF equity values can be reproduced using the individual workbooks' saved FCFF schedules, discount rates, terminal growth rates and equity bridges.

### Valuation assumptions and sensitivity

The following stress test varies WACC and terminal growth by one percentage point around each workbook's base case. Explicit forecast FCFF, the equity bridge and share counts are held fixed; this is a discount-rate/terminal-value sensitivity, not a full operating forecast or a probability range.

| Company | WACC | Terminal growth | PV terminal / operating value | Adverse case (INR/share) | Base case | Favourable case |
|---|---:|---:|---:|---:|---:|---:|
| Hindustan Unilever | 11.64% | 3.00% | 62.74% | 448.04 | 524.01 | 645.01 |
| ITC | 11.61% | 4.00% | 65.41% | 160.18 | 186.77 | 232.06 |
| Nestlé India | 11.44% | 4.00% | 71.09% | 187.03 | 227.98 | 298.81 |
| Varun Beverages | 11.33% | 4.00% | 88.64% | 67.09 | 87.71 | 123.90 |
| Britannia Industries | 11.33% | 5.20% | 67.47% | 1,109.84 | 1,359.19 | 1,847.00 |

Adverse: WACC +1 percentage point and terminal growth -1 percentage point. Favourable: WACC -1 percentage point and terminal growth +1 percentage point. All five favourable scenarios still fall below the consolidated reference prices; this narrow stress test does not establish that the stocks are overvalued in the market.

#### ITC: two-way sensitivity (INR per share)

| WACC / terminal growth | 3% | 4% | 5% |
|---|---:|---:|---:|
| 10.61% | 191.54 | 208.73 | 232.06 |
| 11.61% | 174.04 | **186.77** | 203.36 |
| 12.61% | 160.18 | 169.91 | 182.20 |

Calculations use unrounded WACC internally. The other company grids can be generated with the accompanying Python script.

## Company-level interpretation

- **Hindustan Unilever:** The model forecasts declining explicit FCFF from about INR 11,749 crore to INR 10,702 crore, despite a positive expected-growth input. Review reinvestment assumptions and the reconciliation between forecast operating earnings and cash flow. The relative P/E estimate (INR 3,468.73) differs considerably from the DCF estimate.
- **ITC:** DCF is INR 186.77, versus EV/EBITDA-implied INR 508.70 and P/E-implied INR 626.78. The model adds INR 38,128 crore of investments as assumed non-operating assets; their classification deserves verification. The model review notes also flag peer-table inconsistencies, so relative valuation cannot be taken as independently validated.
- **Nestlé India:** The highest reported ROE (75.21%) and ROA (27.60%) coexist with the largest DCF-implied downside (-84.70%). Returns and valuation are different analytical questions. Check the denominator definitions and reporting periods; the DCF excludes NCI because a value was unavailable.
- **Varun Beverages:** The explicit forecast begins with negative FCFF (about INR -647 crore), reaching INR 3,222 crore by year five. Terminal value contributes 88.64% of discounted operating asset value. This concentration makes long-run cash-flow assumptions especially important.
- **Britannia Industries:** Revenue is projected to increase from INR 19,151.59 crore in FY2026 to INR 24,888.71 crore in FY2031 (about 30% cumulative growth), but explicit FCFF declines from INR 2,847 crore to INR 2,030 crore. The 5.20% terminal growth assumption is the highest of the sample and warrants justification.

## Data integrity and model limitations

The master workbook and individual DCF sheets have different saved reference prices:

| Company | Master price (INR) | Individual DCF sheet price (INR) |
|---|---:|---:|
| Hindustan Unilever | 2,070.00 | 2,096.50 |
| ITC | 259.85 | 260.00 |
| Nestlé India | 1,490.00 | 1,507.00 |
| Varun Beverages | 437.00 | 438.25 |
| Britannia Industries | 5,617.20 | 5,615.00 |

The master snapshot is used consistently for the cross-company comparisons. Exact market reference dates have not been established. The portfolio presentation is dated December 2026; this is not evidence that the market prices are from that date.

The DCF discounts the five explicit cash flows at mid-year periods (0.5 to 4.5 years) and the terminal value at five years. Terminal cash flow is calculated as year-five FCFF multiplied by (1 + terminal growth). The sensitivity keeps those conventions and the workbook equity adjustments unchanged. It does not recalculate reinvestment rates or the operating forecast in response to WACC or terminal growth changes.

Reconciliation checks compare values across model layers; agreement does not establish that raw financial data or formula assumptions are correct. Some market EV bridges are unreconciled. The Power BI report contains 14 visual definitions in one report page; it has not been refreshed or tested here. Aggregate per-share price measures and charts mixing per-share and total enterprise values need refinement.

## Reproduction

Run [dcf_sensitivity.py](dcf_sensitivity.py) with Python 3; no third-party packages are needed. Inputs are transcribed from the saved individual DCF sheets. This independent arithmetic check does not recalculate Excel, re-estimate forecasts or audit financial statements.

Source: supplied final Excel models (DCF and, for ITC, Model Review Notes worksheets), consolidated master workbook, supplied Power BI report and December 2026 portfolio presentation. Template attribution: The Valuation School where shown in the original materials.
