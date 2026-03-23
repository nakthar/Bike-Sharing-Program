--[EXTRA-CREDIT] Find the percentage of trips in each municipality. A trip belongs to a municipality as long as its start station or end station is in the municipality. 
--For example, if a trip started from station A in municipality P and ended in station B in municipality Q, then the trip belonged to both municipality P and municipality Q. 
--If P equals to Q, the trip is only counted once. Display each percentage rounded to 2 decimal places

with all_municipality(station_id, municipality) as (SELECT station_id, municipality FROM station),
	 station_trip(trip_id, municipality) as (SELECT trip.id, am.municipality FROM trip, all_municipality as am WHERE trip.start_station_id = am.station_id and start_station_id is not NULL
											 UNION
											SELECT trip.id, am.municipality FROM trip, all_municipality as am WHERE trip.end_station_id = am.station_id and end_station_id is not NULL),
	 count_station_trip(count_trip, municipality) as (SELECT count(distinct st.trip_id), st.municipality FROM station_trip as st group by st.municipality),
	 total_trip(count_trip) as (SELECT count(*) FROM trip WHERE start_station_id is not NULL or end_station_id is not NULL)

SELECT cst.municipality, round(cst.count_trip * 100.0/tt.count_trip, 2) as percent_trip
FROM count_station_trip as cst,  total_trip as tt


