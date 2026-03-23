-- Q3: List the number of stations in each municipality. Display them in decreasing order of station count, breaking ties by the municipality name in alphabetical order

SELECT count(station_id) as station_count, municipality
FROM station
group by municipality 
ORDER by station_count DESC