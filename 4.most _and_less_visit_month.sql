
-- Find the months with the most and least visitors in the district 'Hyderabad'.

WITH d AS (
    SELECT 
        month,
        visitors,
        RANK() OVER (ORDER BY visitors DESC) AS most_visit,
        RANK() OVER (ORDER BY visitors ASC) AS less_visit
    FROM all_vistors
    WHERE district = 'Hyderabad'
)

SELECT 
    month,
    visitors,
    CASE 
        WHEN most_visit = 1 THEN 'PEAK'
        WHEN less_visit = 1 THEN 'LOW'
    END AS category
FROM d
WHERE most_visit = 1 
   OR less_visit = 1
ORDER BY visitors DESC;
