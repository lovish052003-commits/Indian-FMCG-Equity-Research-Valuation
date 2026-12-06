-- 02: Run AFTER 01_Create_FMCG_Database.sql.
USE [FMCG_Valuation_Updated];
GO

-- Dashboard view: percentages are percentage points, not fractions.
-- Market EV and market equity value are preserved from the workbook.
-- DCF EV is the value of operating assets (PV FCFF + PV TV).
CREATE OR ALTER VIEW dbo.vw_fmcg_executive_summary AS
SELECT
    c.company_id,
    c.company_name,
    c.ticker,
    v.current_price,
    v.dcf_price,
    x.dcf_upside_pct,
    CASE
        WHEN v.current_price <= 0 THEN 'NOT AVAILABLE'
        WHEN v.dcf_price > v.current_price * 1.10 THEN 'BUY'
        WHEN v.dcf_price < v.current_price * 0.90 THEN 'SELL'
        ELSE 'HOLD'
    END AS recommendation,
    v.workbook_upside_pct,
    v.workbook_recommendation,
    v.ev_ebitda_price,
    v.pe_price,
    x.ev_ebitda_upside_pct,
    x.pe_upside_pct,
    v.wacc_pct,
    v.pv_fcff_cr,
    v.pv_tv_cr,
    v.market_enterprise_val_cr,
    d.dcf_enterprise_val_cr,
    CAST(100.0 * v.pv_fcff_cr / NULLIF(d.dcf_enterprise_val_cr, 0) AS decimal(19,6))
        AS explicit_fcff_contrib_pct,
    CAST(100.0 * v.pv_tv_cr / NULLIF(d.dcf_enterprise_val_cr, 0) AS decimal(19,6))
        AS terminal_value_contrib_pct,
    v.cash_cr,
    v.debt_cr,
    v.cash_cr - v.debt_cr AS net_cash_cr,
    CASE
        WHEN v.cash_cr > v.debt_cr THEN 'Net Cash'
        WHEN v.cash_cr < v.debt_cr THEN 'Net Debt'
        ELSE 'Neutral'
    END AS net_cash_status,
    v.market_equity_val_cr,
    v.shares_outstanding_cr,
    v.roa_pct,
    v.roe_pct,
    v.altman_z_score,
    v.ebitda_cr,
    v.net_profit_cr
FROM dbo.companies AS c
JOIN dbo.valuation_outputs AS v ON c.company_id = v.company_id
CROSS APPLY (VALUES (v.pv_fcff_cr + v.pv_tv_cr)) AS d(dcf_enterprise_val_cr)
CROSS APPLY (VALUES (
    CAST(100.0 * (v.dcf_price - v.current_price) / NULLIF(v.current_price, 0) AS decimal(19,6)),
    CAST(100.0 * (v.ev_ebitda_price - v.current_price) / NULLIF(v.current_price, 0) AS decimal(19,6)),
    CAST(100.0 * (v.pe_price - v.current_price) / NULLIF(v.current_price, 0) AS decimal(19,6))
)) AS x(dcf_upside_pct, ev_ebitda_upside_pct, pe_upside_pct);
GO

-- 1. DCF upside and model signal.
SELECT company_name, ticker, current_price, ROUND(dcf_price, 2) AS dcf_price,
       ROUND(dcf_upside_pct, 2) AS dcf_upside_pct, recommendation
FROM dbo.vw_fmcg_executive_summary
ORDER BY dcf_upside_pct DESC;

-- 2. DCF value decomposition.
SELECT company_name, ROUND(dcf_enterprise_val_cr, 2) AS dcf_enterprise_val_cr,
       ROUND(pv_fcff_cr, 2) AS pv_fcff_cr, ROUND(pv_tv_cr, 2) AS pv_tv_cr,
       ROUND(explicit_fcff_contrib_pct, 2) AS explicit_fcff_contrib_pct,
       ROUND(terminal_value_contrib_pct, 2) AS terminal_value_contrib_pct
FROM dbo.vw_fmcg_executive_summary
ORDER BY terminal_value_contrib_pct DESC;

-- 3. Net cash/debt position (not a complete liquidity assessment).
SELECT company_name, cash_cr, debt_cr, ROUND(net_cash_cr, 2) AS net_cash_cr,
       net_cash_status
FROM dbo.vw_fmcg_executive_summary
ORDER BY net_cash_cr DESC;

-- 4. DCF upside relative to the five-company sample average.
SELECT company_name, current_price, ROUND(dcf_price, 2) AS dcf_price,
       ROUND(wacc_pct, 2) AS wacc_pct,
       ROUND(dcf_upside_pct, 2) AS dcf_upside_pct,
       ROUND(AVG(dcf_upside_pct) OVER(), 2) AS sample_avg_dcf_upside_pct,
       ROUND(dcf_upside_pct - AVG(dcf_upside_pct) OVER(), 2) AS variance_from_avg_pp
FROM dbo.vw_fmcg_executive_summary
ORDER BY dcf_upside_pct DESC;

-- 5. Comparable valuations ranked by upside, not absolute share prices.
SELECT company_name,
       ROUND(pe_price, 2) AS pe_price,
       ROUND(pe_upside_pct, 2) AS pe_upside_pct,
       DENSE_RANK() OVER (ORDER BY pe_upside_pct DESC) AS pe_valuation_rank,
       ROUND(ev_ebitda_price, 2) AS ev_ebitda_price,
       ROUND(ev_ebitda_upside_pct, 2) AS ev_ebitda_upside_pct,
       DENSE_RANK() OVER (ORDER BY ev_ebitda_upside_pct DESC) AS ev_ebitda_valuation_rank
FROM dbo.vw_fmcg_executive_summary
ORDER BY pe_valuation_rank, ev_ebitda_valuation_rank;

-- 6. Return on assets and equity.
SELECT company_name, ROUND(roa_pct, 2) AS roa_pct, ROUND(roe_pct, 2) AS roe_pct,
       DENSE_RANK() OVER (ORDER BY roa_pct DESC) AS roa_rank,
       DENSE_RANK() OVER (ORDER BY roe_pct DESC) AS roe_rank
FROM dbo.vw_fmcg_executive_summary
ORDER BY roe_rank;

-- 7. Financial performance.
SELECT company_name, ROUND(ebitda_cr, 2) AS ebitda_cr,
       ROUND(net_profit_cr, 2) AS net_profit_cr,
       DENSE_RANK() OVER (ORDER BY ebitda_cr DESC) AS ebitda_rank,
       DENSE_RANK() OVER (ORDER BY net_profit_cr DESC) AS net_profit_rank
FROM dbo.vw_fmcg_executive_summary
ORDER BY ebitda_rank;

-- 8. Altman score (rank only; formula-specific distress thresholds not assumed).
SELECT company_name, ROUND(altman_z_score, 2) AS altman_z_score,
       DENSE_RANK() OVER (ORDER BY altman_z_score DESC) AS z_score_rank
FROM dbo.vw_fmcg_executive_summary
ORDER BY z_score_rank;

-- 9. Cost of capital comparison.
SELECT company_name, ROUND(wacc_pct, 2) AS wacc_pct,
       ROUND(AVG(wacc_pct) OVER(), 2) AS sample_avg_wacc_pct,
       DENSE_RANK() OVER (ORDER BY wacc_pct ASC) AS lowest_wacc_rank
FROM dbo.vw_fmcg_executive_summary
ORDER BY lowest_wacc_rank;

-- 10. Cross-method comparison.
SELECT company_name, current_price, ROUND(dcf_price, 2) AS dcf_price,
       ROUND(pe_price, 2) AS pe_price, ROUND(ev_ebitda_price, 2) AS ev_ebitda_price,
       ROUND(dcf_upside_pct, 2) AS dcf_upside_pct,
       ROUND(pe_upside_pct, 2) AS pe_upside_pct,
       ROUND(ev_ebitda_upside_pct, 2) AS ev_ebitda_upside_pct
FROM dbo.vw_fmcg_executive_summary
ORDER BY dcf_upside_pct DESC;

-- 11. Source checks: flags, not automatic corrections.
SELECT company_name,
       ROUND(dcf_upside_pct - workbook_upside_pct, 6) AS upside_difference_pp,
       CASE WHEN ABS(dcf_upside_pct - workbook_upside_pct) <= 0.01
            AND recommendation = workbook_recommendation
            THEN 'MATCH' ELSE 'REVIEW' END AS workbook_signal_check,
       ROUND(market_equity_val_cr - current_price * shares_outstanding_cr, 2)
            AS market_equity_vs_price_times_shares_cr,
       ROUND(market_enterprise_val_cr - (market_equity_val_cr + debt_cr - cash_cr), 2)
            AS market_ev_bridge_residual_cr,
       ROUND(explicit_fcff_contrib_pct + terminal_value_contrib_pct, 2)
            AS dcf_contribution_total_pct
FROM dbo.vw_fmcg_executive_summary;
-- EV residual may include other adjustments or inconsistent source inputs.

-- 12. Dashboard source: all companies and all model metrics.
SELECT * FROM dbo.vw_fmcg_executive_summary ORDER BY company_name;

-- Optional: positive DCF upside only (no rows for the current snapshot).
SELECT * FROM dbo.vw_fmcg_executive_summary WHERE dcf_upside_pct > 0;

-- Optional: count model recommendations.
SELECT recommendation, COUNT(*) AS company_count
FROM dbo.vw_fmcg_executive_summary
GROUP BY recommendation;
GO
