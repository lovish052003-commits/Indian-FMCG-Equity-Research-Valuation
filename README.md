# Indian FMCG Equity Research & Valuation

A five-company equity research portfolio combining Excel-based financial modelling, SQL Server analytics and Power BI visualization.

**Coverage:** Hindustan Unilever, ITC, Nestlé India, Varun Beverages and Britannia Industries.

## Research workflow

1. Historical financial statements and ratio analysis in Excel.
2. Forecasting, beta regression, CAPM/WACC, FCFF-based DCF and comparable valuation.
3. Consolidation of valuation and financial metrics into a master dataset.
4. SQL executive-summary view, 12 numbered analytical queries and validation checks.
5. Power BI dashboard for cross-company comparison.

## Selected model results

All prices are workbook snapshot values in INR per share, not live quotes. These are model outputs, not independently verified fair values.

| Company | Snapshot price | DCF estimate | DCF upside/downside | EV/EBITDA implied price | P/E implied price |
|---|---:|---:|---:|---:|---:|
| Hind. Unilever | 2,070.00 | 524.01 | -74.69% | 2,382.69 | 3,468.73 |
| ITC | 259.85 | 186.77 | -28.12% | 508.70 | 626.78 |
| Nestle India | 1,490.00 | 227.98 | -84.70% | 928.18 | 1,037.86 |
| Varun Beverages | 437.00 | 87.71 | -79.93% | 618.17 | 548.70 |
| Britannia Inds. | 5,617.20 | 1,359.19 | -75.80% | 4,834.91 | 5,898.75 |

The DCF outputs are below snapshot prices for all five companies. ITC has the smallest model-implied downside. Differences between DCF and relative valuation motivate further review of forecast assumptions, terminal growth, capital costs and peer selection.

## Research highlights

- **DCF sensitivity:** independently reproduced the five saved base-case DCF outputs using the forecast cash flows, WACC, terminal growth and equity bridges. A fixed-FCFF stress test varies WACC and terminal growth by ±1 percentage point.
- **Terminal value:** Varun Beverages derives 88.64% of its discounted operating asset value from terminal value, the highest in the sample.
- **Profitability:** Nestlé India has the highest reported ROE (75.21%) and ROA (27.60%) in the master dataset.
- **Source reconciliation:** the individual DCF sheets and master workbook have slightly different reference prices. The master prices are used for the comparative analysis; the price dates require confirmation.

[Read the detailed research findings and sensitivity table](07_Research_Insights/RESEARCH_FINDINGS.md).

## Repository contents

| File | Contents |
|---|---|
| [Valuation snapshot](02_Master_Dataset/valuation_snapshot.csv) | Consolidated five-company dataset |
| [Data dictionary](02_Master_Dataset/DATA_DICTIONARY.md) | Definitions, units and data limitations |
| [Research findings](07_Research_Insights/RESEARCH_FINDINGS.md) | Company-specific interpretation, sensitivity and source checks |
| [DCF sensitivity code](07_Research_Insights/dcf_sensitivity.py) | Reproducible fixed-FCFF stress test in Python 3 |
| [Database setup](03_SQL_Analysis/01_Create_FMCG_Database.sql) | Reconstructed SQL Server schema and source values |
| [Analytical queries](03_SQL_Analysis/02_FMCG_Valuation_Queries.sql) | Executive summary view, 12 analytical queries and validation checks |

The original five Excel models, master workbook, Power BI PBIX, presentation PDF/PPTX and selected screenshots are prepared separately and pending upload. 

## Reproduce the analysis

- In SQL Server Management Studio, run the database setup script on a fresh project database, then the analytical queries script. The setup script was reconstructed from the consolidated workbook and has not been executed against SQL Server in this environment. Percentages are expressed in percentage points.
- Once the original workbooks are uploaded, open them in desktop Excel and review formula links and assumptions before recalculation.
- Once the PBIX is uploaded, open it in Power BI Desktop and update local data source paths or connection settings if prompted. The report has not been refreshed here.

## Sources and limitations

- Financial data source identified in the project: [Screener.in](https://www.screener.in/). The original valuation sheets include template branding from The Valuation School. Verify permission to redistribute template content, raw market data and all embedded assets before adding the original binary workbooks to this public repository.
- The underlying models have not been independently audited. Some market enterprise-value bridges have residuals; the SQL flags these rather than forcing reconciliation. Dashboard aggregation and mixed-unit visuals should be reviewed before relying on the analysis.
- Market snapshot dates and reporting periods should be checked in the individual source sheets. No live pricing is implied.
- This is an educational research portfolio, not an investment recommendation. Model-generated BUY/HOLD/SELL labels reflect mechanical thresholds only.

## Tools

Microsoft Excel · SQL Server · SQL Server Management Studio · Power BI Desktop
