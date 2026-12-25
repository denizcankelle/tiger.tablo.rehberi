-- Satış elemanı bazında net satış
-- Satış elemanı fatura başlığından alınır. Elemanı girilmemiş faturalar "Belirtilmemiş" satırında toplanır.
-- Satış elemanı tablosu bazı sürümlerde LG_SLSMAN adıyla ortaktır ve FIRMNR alanıyla firmaya ayrılır.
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
SELECT COALESCE(s.CODE, '-') AS ELEMAN_KODU, COALESCE(s.DEFINITION_, 'Belirtilmemiş') AS ELEMAN_ADI,
       c.FATURA AS FATURA_SAYISI, c.CIRO AS NET_SATIS,
       ROUND(100.0 * c.CIRO / NULLIF(SUM(c.CIRO) OVER (), 0), 2) AS PAY_YUZDESI
FROM C c
LEFT JOIN LG_SLSMAN s ON s.LOGICALREF = c.SALESMANREF
ORDER BY c.CIRO DESC;
