--Q4. What percentage of registered female users participated in the bike sharing program? Output a single value as your answer rounded to 2 decimal places.  
--Answer: 17.28

with female_count(f_count) as (SELECT count(gender) FROM trip WHERE gender = "Female" and user_type="Registered")

SELECT round(fc.f_count*100.0/ count(*), 2) as female_per
FROM female_count as fc, trip