
-- Query to fd top 3 and bottom 3 districts by domestic to foreign visitor ratio

WITH d AS (
    SELECT 
        district,
        SUM(CASE WHEN visitor_type = 'Domestic' THEN visitors END) AS total_domestic,
        SUM(CASE WHEN visitor_type = 'Foreign' THEN visitors END) AS total_foreign,
        SUM(CASE WHEN visitor_type = 'Domestic' THEN visitors END) 
        / NULLIF(SUM(CASE WHEN visitor_type = 'Foreign' THEN visitors END), 0) AS ratio
    FROM all_vistors
    GROUP BY district
),

data AS (
    SELECT 
        district,
        ratio,
        DENSE_RANK() OVER (ORDER BY ratio ASC)  AS low_rk,
        DENSE_RANK() OVER (ORDER BY ratio DESC) AS high_rk
    FROM d
    WHERE total_domestic IS NOT NULL
      AND total_foreign IS NOT NULL
      AND ratio IS NOT NULL
)

SELECT 
    district,
    ratio,
    CASE 
        WHEN high_rk  <=3 THEN 'Top District'      -- highest ratio
        WHEN low_rk   <=3 THEN 'Bottom District'   -- lowest ratio
    END AS category
FROM data
WHERE high_rk  <=3
   OR low_rk   <=3
ORDER BY ratio DESC;

