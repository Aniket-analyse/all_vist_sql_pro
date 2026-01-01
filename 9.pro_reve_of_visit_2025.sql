-- Total Revenue = (Foreign_2025 × 5600) + (Domestic_2025 × 1200)
-- Foreign_2025 = 380,000
-- Domestic_2025 = 2,400,000
-- Revenue = (380,000 × 5600) + (2,400,000 × 1200)
-- Revenue ≈ ₹3,12,80,00,000 + ₹28,80,00,000
-- Revenue ≈ ₹341 crore (approx)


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
), final_forecast AS (
SELECT
    visitor_type,
    visitors_2019,
    ROUND(visitors_2019 * (1 + annual_growth_rate * (2025-2019))) AS forecast_2025
FROM growth
), revenue_calc AS (
SELECT 
    SUM(CASE WHEN visitor_type = 'Foreign' THEN forecast_2025 * 5600 ELSE 0 END) +
    SUM(CASE WHEN visitor_type = 'Domestic' THEN forecast_2025 * 1200 ELSE 0 END) AS total_revenue_2025
FROM final_forecast
)
SELECT CONCAT('₹', total_revenue_2025/10000000,' crore') AS estimated_revenue_2025
FROM revenue_calc;