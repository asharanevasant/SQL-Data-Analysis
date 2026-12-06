/*
Lift Overloaded (Part 1)
You are given a table of list of lifts , their maximum capacity and people along with their weight who wants to enter into it. You need to make sure maximum people enter into the lift without lift getting overloaded.

For each lift find the comma separated list of people who can be accommodated. The comma separated list should have people in the order of their weight in increasing order, display the output in increasing order of id.
Table: lifts
+-------------+-----------+
| COLUMN_NAME | DATA_TYPE |
+-------------+-----------+
| capacity_kg | int       |
| id          | int       |
+-------------+-----------+
Table: lift_passengers
+----------------+-------------+
| COLUMN_NAME    | DATA_TYPE   |
+----------------+-------------+
| passenger_name | varchar(10) |
| weight_kg      | int         |
| lift_id        | int         |


*/

;with cte
as
(select * , sum(weight_kg) over(partition by id order by weight_kg rows between unbounded preceding and current row ) weight_running_sum
from lifts l
join lift_passengers lp
on l.id = lp.lift_id  
)
select id, string_agg(passenger_name,',') 
within group (order by weight_kg) as passenger_list 
from cte
where weight_running_sum <= capacity_kg
group by id
order by id
;
