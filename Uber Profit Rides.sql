/*
A profit ride for a Uber driver is considered when the start location 
and start time of a ride exactly match with the previous ride's end location and end time. 

Write an SQL to calculate total number of rides and total profit rides by each driver, display the output in ascending order of id.

Table: drivers
+-------------+-------------+
| COLUMN_NAME | DATA_TYPE   |
+-------------+-------------+
| id          | varchar(10) |
| start_loc   | varchar(1)  |
| start_time  | time        |
| end_loc     | varchar(1)  |
| end_time    | time        |
+-------------+-------------+
*/

;with cte
as
(
select 
	* , 
	lag(end_time) over(partition by id order by start_time) prev_start_time,
	lag(end_loc,1) over(partition by id order by start_time ) prev_end_loc
from drivers
)
select 
	id,
	count(1) total_rides, 
	sum( case 
			when 
				start_loc = isnull(prev_end_loc,0) 
				and
				start_time = prev_start_time then 1 else 0 
		end
	   ) profit_rides
from cte 
group by id
order by 1

;