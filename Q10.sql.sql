--Q10: Find all the bikes that have travelled to all stations in Somerville. A bike has been to a station as long as this station is its start station or end station in one of its trips. 
--For example, if bike #100 travelled from station A to station B in a certain trip, then bike #100 has been to both station A and B. 

with somerville_station(bike_id, station_id) as (SELECT bike_id, station_id FROM trip,station WHERE trip.start_station_id = station.station_id and start_station_id is not NULL and municipality = "Somerville"
										UNION
										SELECT bike_id, station_id FROM trip,station WHERE trip.end_station_id = station.station_id and end_station_id is not NULL and municipality = "Somerville"),
	distinct_station(count_station) as (SELECT count(distinct ss.station_id) FROM somerville_station as ss),
	total_bike_visit(bike_id, count_station) as (SELECT ss.bike_id, count(distinct ss.station_id) FROM somerville_station as ss group by ss.bike_id)
	
SELECT tb.bike_id, tb.count_station
FROM distinct_station as ds, total_bike_visit as tb
WHERE ds.count_station = tb.count_station
order by tb.bike_id