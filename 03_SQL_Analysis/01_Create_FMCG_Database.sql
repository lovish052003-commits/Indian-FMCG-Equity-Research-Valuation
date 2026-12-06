-- Reconstructed from supplied master workbook; not tested on SQL Server.
IF DB_ID(N'FMCG_Valuation_Updated') IS NULL
    EXEC(N'CREATE DATABASE [FMCG_Valuation_Updated]');
GO
USE [FMCG_Valuation_Updated];
GO
SET XACT_ABORT ON;
IF OBJECT_ID(N'dbo.companies', N'U') IS NOT NULL OR OBJECT_ID(N'dbo.valuation_outputs', N'U') IS NOT NULL
    THROW 50001, 'Existing tables found. Review before rerunning.', 1;
BEGIN TRANSACTION;
CREATE TABLE dbo.companies (company_id int PRIMARY KEY, company_name nvarchar(100) NOT NULL, ticker nvarchar(30) NOT NULL);
CREATE TABLE dbo.valuation_outputs (
company_id int PRIMARY KEY REFERENCES dbo.companies(company_id),
current_price decimal(28,12) NOT NULL,
dcf_price decimal(28,12) NOT NULL,
workbook_upside_pct decimal(28,12) NOT NULL,
workbook_recommendation nvarchar(20) NOT NULL,
ev_ebitda_price decimal(28,12) NOT NULL,
pe_price decimal(28,12) NOT NULL,
wacc_pct decimal(28,12) NOT NULL,
pv_fcff_cr decimal(28,12) NOT NULL,
pv_tv_cr decimal(28,12) NOT NULL,
market_enterprise_val_cr decimal(28,12) NOT NULL,
cash_cr decimal(28,12) NOT NULL,
debt_cr decimal(28,12) NOT NULL,
market_equity_val_cr decimal(28,12) NOT NULL,
shares_outstanding_cr decimal(28,12) NOT NULL,
roa_pct decimal(28,12) NOT NULL,
roe_pct decimal(28,12) NOT NULL,
altman_z_score decimal(28,12) NOT NULL,
ebitda_cr decimal(28,12) NOT NULL,
net_profit_cr decimal(28,12) NOT NULL
);
INSERT INTO dbo.companies VALUES
(1, N'Hind. Unilever', N'HINDUNILVR'),
(2, N'ITC', N'ITC'),
(3, N'Nestle India', N'NESTLEIND'),
(4, N'Varun Beverages', N'VBL'),
(5, N'Britannia Inds.', N'BRITANNIA');
INSERT INTO dbo.valuation_outputs (company_id, current_price, dcf_price, workbook_upside_pct, workbook_recommendation, ev_ebitda_price, pe_price, wacc_pct, pv_fcff_cr, pv_tv_cr, market_enterprise_val_cr, cash_cr, debt_cr, market_equity_val_cr, shares_outstanding_cr, roa_pct, roe_pct, altman_z_score, ebitda_cr, net_profit_cr) VALUES
(1, 2070, 524.0112592252145, -74.68544641424086, N'SELL', 2382.692881860369, 3468.7267057713966, 11.639541282808112, 43691.01308131554, 73570.21450520256, 484409.04, 3248, 1478, 486367.2, 234.96, 18.84699970551563, 30.64977939902793, 11.590269955209473, 15039, 15040),
(2, 259.85, 186.770846168434, -28.12359200752974, N'SELL', 508.69583712429574, 626.7825923186531, 11.607771503054485, 67672.37454344085, 127969.77381099733, 324977.0630000001, 3008.79, 2399, 325586.85300000006, 1252.98, 23.142479630037435, 29.49128998084708, 13.208712052527503, 27306, 21018),
(3, 1490, 227.981299256072, -84.69924166066632, N'SELL', 928.1758178130955, 1037.864720522821, 11.439636588254553, 12244.686176623409, 30114.96422814549, 287289.37, 1340.87, 444.16, 287316.7, 192.83, 27.604779553491948, 75.2058847554578, 20.140020020778522, 5306.959999999999, 3544.5999999999995),
(4, 437, 87.71089805044515, -79.92885628136266, N'SELL', 618.1694480293227, 548.7039323451709, 11.329045758465377, 3427.149502854196, 26733.987709696758, 147992.36, 1998.49, 2508.18, 147815.25, 338.25, 12.47915083136734, 16.781505079095503, 19.28471304898586, 5069.739999999998, 3036.49),
(5, 5617.2, 1359.1915061046368, -75.80304233239627, N'SELL', 4834.907044095665, 5898.752512901083, 11.330189423822679, 9818.433875594328, 20367.26032571542, 136605.63, 352.44, 1380.28, 135318.348, 24.09, 27.290143248234642, 53.549250286400316, 20.728126100514082, 3514.3400000000006, 2533.49);
COMMIT TRANSACTION;
GO
