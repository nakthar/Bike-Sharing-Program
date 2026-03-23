--Q5: Find the percentage of trips that were below 60 seconds in duration? 
--(These are potentially false starts or users trying to re-dock a bike to ensure it was secure). 
--Output a single value as your answer rounded to 2 decimal places. 

with count_trips (c_trip) as (SELECT count(*)FROM trip WHERE duration < 60)

SELECT round(ct.c_trip*100.0/ count(*),2) as per_trips
FROM count_trips as ct, trip
