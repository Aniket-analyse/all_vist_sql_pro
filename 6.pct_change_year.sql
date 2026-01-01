
-- Percentage Change in Visitors Year over Year

WITH data AS (
SELECT year, SUM(visitors) AS total_visitors
FROM all_vistors
GROUP BY year
ORDER BY year
), pct AS ( 
SELECT year,total_visitors,
LAG(total_visitors) OVER(ORDER BY YEAR) AS L,
total_visitors - LAG(total_visitors) OVER(ORDER BY YEAR) AS diff,
ROUND(
   ((total_visitors - LAG(total_visitors) OVER(ORDER BY YEAR)) 
   / NULLIF(LAG(total_visitors) OVER(ORDER BY YEAR) * 1.0,0)) * 100,
2) AS pct_change
FROM data
)
SELECT year, total_visitors,pct_change
FROM pct;