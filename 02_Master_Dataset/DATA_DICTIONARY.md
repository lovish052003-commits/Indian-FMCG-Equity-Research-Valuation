# Valuation snapshot data dictionary

Source: Consolidated Master Workbook For Dashboard, Sheet1, company rows. Values are saved model outputs, not live data. Percentage fields in this CSV use percentage points (e.g. 11.61 means 11.61%), whereas source Excel percentage cells store fractions.

| Field | Definition | Unit |
|---|---|---|
| company_id | Internal project identifier | Integer |
| company_name, ticker | Company label and market ticker | Text |
| current_price | Consolidated workbook reference price, exact date unconfirmed | INR/share |
| dcf_price | Model DCF equity value per share | INR/share |
| workbook_upside_pct | (DCF price / reference price - 1) × 100 | % |
| workbook_recommendation | Mechanical source model signal | Text |
| ev_ebitda_price, pe_price | Relative valuation implied prices | INR/share |
| wacc_pct | Model weighted average cost of capital | % |
| pv_fcff_cr | Present value of explicit forecast FCFF | INR crore |
| pv_tv_cr | Present value of terminal operating value | INR crore |
| market_enterprise_val_cr | Market enterprise value as recorded in master workbook; not DCF operating value | INR crore |
| cash_cr, debt_cr | Reported model cash and debt inputs | INR crore |
| market_equity_val_cr | Equity market value as recorded in master workbook | INR crore |
| shares_outstanding_cr | Rounded share count in consolidated workbook | Crore shares |
| roa_pct, roe_pct | Model return on assets and return on equity | % |
| altman_z_score | Model financial-health score; formula and thresholds require review | Score |
| ebitda_cr, net_profit_cr | Model financial performance inputs; reporting-period comparability requires review | INR crore |

The SQL view derives DCF operating value as PV of explicit FCFF plus PV of terminal value, and uses the consolidated reference price for percentage comparisons. Market EV may not reconcile exactly with equity value plus debt minus cash; the SQL reports a residual instead of overwriting the source. Do not aggregate stock prices across companies or combine total enterprise values and per-share amounts on an unlabeled common axis.
