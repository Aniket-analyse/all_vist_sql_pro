
--  6: Find Top 5 & Bottom 5 districts by ratio of visitors to population (2019)

WITH pop_dat AS (
    SELECT
        DISTINCT v.district,
        SUM(v.visitors) AS total_visitors,
        p.population_2019,
        SUM(v.visitors) * 1.0 / p.population_2019 AS pop_ratio
    FROM all_vistors v
    JOIN population_data p
        ON p.district_name = v.district
    WHERE v.year = 2019
      AND v.visitors > 0
    GROUP BY v.district, p.population_2019
),
ranked_pop AS (
    SELECT
        district,
        total_visitors,
        pop_ratio,
        DENSE_RANK() OVER (ORDER BY pop_ratio DESC) AS pop_ratio_rank_highest,
        DENSE_RANK() OVER (ORDER BY pop_ratio ASC)  AS pop_ratio_rank_lowest
    FROM pop_dat
)
SELECT
    district,
    total_visitors,
    pop_ratio,
    CASE
        WHEN pop_ratio_rank_highest <= 5 THEN 'Top 5 Highest'
        WHEN pop_ratio_rank_lowest  <= 5 THEN 'Bottom 5 Lowest'
    END AS rank_category
FROM ranked_pop
WHERE pop_ratio_rank_highest <= 5
   OR pop_ratio_rank_lowest  <= 5
ORDER BY pop_ratio DESC;



-- SQL query to find the top 5 and bottom 5 districts by the ratio of population TO visitors in 2019
-- Assuming we have two tables: all_visitors (district, year, visitors) and population_data (district_name, population_2019)


-- Project: Find Top 5 & Bottom 5 Districts by Visitors-to-Population Ratio in 2019

WITH district_stats AS (
    SELECT
        d.district,
        SUM(d.visitors) AS total_visitors_2019,
        p.population_2019
    FROM all_vistors d
    JOIN population_data p
        ON d.district = p.district_name
    WHERE d.year = 2019 
      AND d.visitors IS NOT NULL 
      AND d.visitors > 0
    GROUP BY d.district, p.population_2019
),

ratio_calc AS (
    SELECT
        district,
        total_visitors_2019,
        population_2019,
        ROUND((total_visitors_2019 * 1.0 / population_2019), 4) AS ratio
    FROM district_stats
)

-- 🔝 TOP 5 DISTRICTS (Highest Visitors-to-Population Ratio)
SELECT 
    district,
    total_visitors_2019,
    population_2019,
    ratio
FROM ratio_calc
ORDER BY ratio DESC
LIMIT 5


-- 🔻 BOTTOM 5 DISTRICTS (Lowest Visitors-to-Population Ratio)
-- SELECT 
--     district,
--     total_visitors_2019,
--     population_2019,
--     ratio
-- FROM ratio_calc
-- ORDER BY ratio ASC
-- LIMIT 5;
-- 6.t&b_5_dis_pop_to_vis_ratio