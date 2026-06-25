/*
 * Which physical environments have the highest volume of crimes, 
 * and how drastically does the police arrest rate drop between them?
 * */

SELECT 
	location_description, 
	COUNT(1) as crime_amount,
	(COUNT(CASE WHEN arrest = true THEN 1 END) / COUNT(1) * 100) as arrest_rate,
	EXTRACT(YEAR from date) as year -- for the tableau dashboard filters
FROM bigquery-public-data.chicago_crime.crime
WHERE 
	date >= TIMESTAMP('2021-01-01') AND
	date < TIMESTAMP('2026-01-01') AND
	location_description IS NOT NULL
GROUP BY year, location_description
HAVING crime_amount > 5000
ORDER BY arrest_rate;