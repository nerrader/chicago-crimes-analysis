-- "Does crime volume exhibit a predictable pattern when cross-referencing the hour of the day against the day of the week?"

-- this one gets the data for every day every hour and the crime amount
WITH relevant_data AS (
	SELECT
		FORMAT_DATE('%A', date) as day_of_week,
		CASE
			WHEN EXTRACT(DAYOFWEEK FROM date) = 1 THEN 7
			ELSE EXTRACT(DAYOFWEEK FROM date) - 1
		END as num_day_of_week,
		EXTRACT(HOUR FROM date) as hour,
		COUNT(1) as crime_amount,
		EXTRACT(YEAR FROM DATE) as year, -- for the tableau dashboard filtering
	FROM bigquery-public-data.chicago_crime.crime
	WHERE 
		date >= TIMESTAMP('2021-01-01') AND
		date < TIMESTAMP('2026-01-01') AND
		NOT (EXTRACT(HOUR from date) = 0 AND EXTRACT(MINUTE from date) = 0) -- filters out unknowns
	GROUP BY year, day_of_week, num_day_of_week, hour
)
SELECT 
	year,
	day_of_week, 
	hour, 
	crime_amount
FROM relevant_data
ORDER BY year, num_day_of_week, hour;