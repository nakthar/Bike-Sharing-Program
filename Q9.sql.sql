--Q9: Find the top 10 bikes which have been to most number of distinct stations. A bike has been to a station as long as this station is start station or end station in one of its trips. 
--For example, if bike #100 travelled from station A to station B in a certain trip, then bike #100 has been to both station A and B. Exclude trips with null station ids. 
--Output them in decreasing order of station count breaking ties by the bike id in alphabetical order.

WITH all_station(bike_id, station_id) as (SELECT bike_id, start_station_id FROM trip WHERE start_station_id is not NULL 
					UNION  
					SELECT id, end_station_id FROM trip WHERE end_station_id is not NULL),
	count_station(bike_id, station_count) as (SELECT a_s.bike_id, count(distinct a_s.station_id) FROM all_station as a_s group by a_s.bike_id)
	
SELECT *
FROM count_station as cs
order by cs.station_count DESC
limit 10