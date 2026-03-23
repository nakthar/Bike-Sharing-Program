--Q8: Find the percentage of roundtrips. A trip is classified as a round-trip if its starting station is the same as its ending station. 
--Output a single value as your answer rounded to 2 decimal places. 

with round_count (r_count) as (SELECT count(*) FROM trip WHERE start_station_id = end_station_id)
SELECT round(rc.r_count*100.0/count(*),2) as round_trip
FROM trip, round_count as rc