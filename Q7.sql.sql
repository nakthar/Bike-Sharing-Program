--What is the ratio of average trip duration for casual customers vs registered customers ? Output a single value as your answer rounded to 2 decimal places (10 points)
--Expected Output: 2.31

with c_duration(c_avg) as (SELECT avg(duration) FROM trip WHERE user_type="Casual"), r_duration(r_avg) as (SELECT avg(duration) FROM trip WHERE user_type="Registered")
SELECT round(cd.c_avg/rd.r_avg, 2) as avg_trip
FROM c_duration as cd, r_duration as rd
