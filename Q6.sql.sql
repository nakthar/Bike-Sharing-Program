--Find the longest trip recorded. Output a single tuple with the trip details

SELECT *
FROM trip
order by duration DESC
limit 1