
--- SQL to calculate CAGR and forecast visitors for Hyderabad district by visitor type for 2025


-- WITH yearly_data AS (
--   SELECT 
--     year,
--     visitor_type,
--     SUM(visitors) AS total_visitors
--   FROM all_vistors
--   WHERE district = 'Hyderabad'
--   GROUP BY year, visitor_type
-- ),
-- base_year AS (
--   SELECT
--     visitor_type,
--     SUM(total_visitors) AS visitors_2019
--   FROM yearly_data
--   WHERE year = 2019
--   GROUP BY visitor_type
-- ),
-- cagr AS (
--   SELECT
--     (POWER(
--       (MAX(total_visitors) * 1.0 / MIN(total_visitors)),
--       1.0 / (MAX(year) - MIN(year))
--     ) - 1) AS CAGR
--   FROM yearly_data
-- )
-- SELECT
--     b.visitor_type,
--     b.visitors_2019,
--     ROUND(b.visitors_2019 * POWER(1 + c.CAGR, 2025-2019)) AS Forecast_2025
-- FROM base_year b
-- CROSS JOIN cagr c;
 -- this query show unrealistic high growth due to small base in 2016

--- SQL to forecast visitors for Hyderabad district by visitor type for 2025 using linear growth

WITH base AS (
  SELECT
    visitor_type,
    SUM(CASE WHEN year = 2019 THEN visitors END) AS visitors_2019,
    SUM(CASE WHEN year = 2016 THEN visitors END) AS visitors_2016
  FROM all_vistors
  WHERE district = 'Hyderabad'
  GROUP BY visitor_type
),
growth AS (
  SELECT
    visitor_type,
    visitors_2019,
    visitors_2016,
    ((visitors_2019 - visitors_2016) / visitors_2016::float) / 3 AS annual_growth_rate
  FROM base
)
SELECT
    visitor_type,
    visitors_2019,
    ROUND(visitors_2019 * (1 + annual_growth_rate * (2025-2019))) AS forecast_2025
FROM growth;
