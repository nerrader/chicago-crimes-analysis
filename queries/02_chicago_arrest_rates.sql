/*
 * "What is the overall arrest rate across different crime categories,
 * and are certain types of crimes becoming harder for law enforcement to clear over time?"
 * */

SELECT 
	EXTRACT(YEAR FROM date) as year,
	primary_type,
	((COUNT(CASE WHEN arrest = TRUE THEN 1 END) / COUNT(1)) * 100) as arrest_rate
FROM bigquery-public-data.chicago_crime.crime
WHERE date >= TIMESTAMP('2021-01-01') AND date < TIMESTAMP('2026-01-01')
GROUP BY year, primary_type
HAVING COUNT(1) > 0
ORDER BY year, arrest_rate DESC;