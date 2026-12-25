-- Customer checks and notes: count and amount by status and due month
-- Collected (8), returned (6) and endorsed (2) documents are treated as closed and left out.
SELECT CASE WHEN s.DOC = 1 THEN 'Check' ELSE 'Note' END AS KIND,
       CASE s.CURRSTAT
            WHEN 1 THEN 'On hand'
            WHEN 3 THEN 'Given as collateral'
            WHEN 4 THEN 'At the bank for collection'
            WHEN 5 THEN 'At the bank, protested'
            WHEN 7 THEN 'Protested'
            WHEN 11 THEN 'Not covered'
            WHEN 12 THEN 'Cannot be collected'
       END AS DOC_STATUS,
       YEAR(s.DUEDATE) AS DUE_YEAR, MONTH(s.DUEDATE) AS DUE_MONTH,
       COUNT(*) AS DOC_COUNT, SUM(s.AMOUNT) AS TOTAL
FROM LG_001_01_CSCARD s
WHERE s.DOC IN (1, 2) AND s.CANCELLED = 0 AND s.CURRSTAT IN (1, 3, 4, 5, 7, 11, 12)
GROUP BY s.DOC, s.CURRSTAT, YEAR(s.DUEDATE), MONTH(s.DUEDATE)
ORDER BY DUE_YEAR, DUE_MONTH, s.DOC, s.CURRSTAT;
