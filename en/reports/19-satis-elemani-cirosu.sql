-- Net sales by salesperson
-- The salesperson comes from the invoice header. Invoices without one are added up in the "Not set" row.
-- In some versions the salesperson table is shared as LG_SLSMAN and split by company in FIRMNR.
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS BAS, CAST('2026-12-31' AS date) AS BIT
), C AS (
    SELECT f.SALESMANREF, COUNT(*) AS FATURA,
           SUM(CASE WHEN f.TRCODE IN (7, 8, 9) THEN 1 ELSE -1 END * (f.NETTOTAL - f.TOTALVAT)) AS CIRO
    FROM LG_001_01_INVOICE f
    JOIN P ON f.DATE_ BETWEEN P.BAS AND P.BIT
    WHERE f.TRCODE IN (2, 3, 7, 8, 9) AND f.CANCELLED = 0
    GROUP BY f.SALESMANREF
)
SELECT COALESCE(s.CODE, '-') AS SALESPERSON_CODE, COALESCE(s.DEFINITION_, 'Not set') AS SALESPERSON_NAME,
       c.FATURA AS INVOICE_COUNT, c.CIRO AS NET_SALES,
       ROUND(100.0 * c.CIRO / NULLIF(SUM(c.CIRO) OVER (), 0), 2) AS SHARE_PERCENT
FROM C c
LEFT JOIN LG_SLSMAN s ON s.LOGICALREF = c.SALESMANREF
ORDER BY c.CIRO DESC;
