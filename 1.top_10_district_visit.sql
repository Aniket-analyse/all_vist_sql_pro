--  Top 10 districts by number of visitors


SELECT district,
	SUM(visitors) AS visit
FROM all_vistors
WHERE visitors IS NOT NULL
GROUP BY district
ORDER BY visit DESC
LIMIT 10;