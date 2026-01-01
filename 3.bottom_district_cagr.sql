
-- Top 3 districts with Lowest CAGR in visitors from 2016 to 2019


--- Find top 3 districts with highest CAGR in visitors from 2016 to 2019

WITH cag AS (
    SELECT 
        district,
        ROUND(
            POWER(
                (SUM(CASE WHEN year = 2019 THEN visitors END) * 1.0) / 
                NULLIF(SUM(CASE WHEN year = 2016 THEN visitors END), 0),
                1.0/3
            ) - 1, 
        2) AS cagr
    FROM all_vistors
    GROUP BY district
)
SELECT district, cagr
FROM cag
WHERE cagr IS NOT NULL
ORDER BY cagr DESC
LIMIT 3;
 