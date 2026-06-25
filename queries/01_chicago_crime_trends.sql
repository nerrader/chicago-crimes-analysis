/*
How has the overall volume of crime in Chicago evolved over the last 5 years, 
and which specific crime categories are driving these changes?"
*/

-- this gets the year, primary_type of crime, and the amount of crime commited for that primary_type for each year
SELECT 
	EXTRACT(YEAR FROM date) as year, 
	primary_type, 
	COUNT(1) as amount 
FROM bigquery-public-data.chicago_crime.crime
WHERE 
	date >= TIMESTAMP('2021-01-01') AND 
	date < TIMESTAMP('2026-01-01')
GROUP BY year, primary_type
ORDER BY year ASC, amount DESC;

-- this just gets the total yearly crimes per year
SELECT	
	EXTRACT(YEAR FROM date) AS year,
	COUNT(1) as total_yearly_crimes
FROM bigquery-public-data.chicago_crime.crime
WHERE date >= TIMESTAMP('2021-01-01') AND date < TIMESTAMP('2026-01-01')
GROUP BY year
ORDER BY year;