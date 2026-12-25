-- Müşteri çek ve senetleri: durum ve vade ayına göre adet ve tutar
-- Tahsil edilen (8), iade edilen (6) ve ciro edilenler (2) sonuçlanmış sayılır ve listeye girmez.
SELECT CASE WHEN s.DOC = 1 THEN 'Çek' ELSE 'Senet' END AS TUR,
       CASE s.CURRSTAT
            WHEN 1 THEN 'Portföyde'
            WHEN 3 THEN 'Teminatta'
            WHEN 4 THEN 'Tahsilde'
            WHEN 5 THEN 'Protestolu tahsilde'
            WHEN 7 THEN 'Protestolu'
            WHEN 11 THEN 'Karşılıksız'
            WHEN 12 THEN 'Tahsil edilemiyor'
       END AS DURUM,
       YEAR(s.DUEDATE) AS VADE_YILI, MONTH(s.DUEDATE) AS VADE_AYI,
       COUNT(*) AS ADET, SUM(s.AMOUNT) AS TUTAR
FROM LG_001_01_CSCARD s
WHERE s.DOC IN (1, 2) AND s.CANCELLED = 0 AND s.CURRSTAT IN (1, 3, 4, 5, 7, 11, 12)
GROUP BY s.DOC, s.CURRSTAT, YEAR(s.DUEDATE), MONTH(s.DUEDATE)
ORDER BY VADE_YILI, VADE_AYI, s.DOC, s.CURRSTAT;
