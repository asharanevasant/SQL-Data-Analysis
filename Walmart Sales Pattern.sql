use coding_problems
go
/*

You are tasked with analyzing the sales data of a Walmart chain with multiple stores across different locations.
The company wants to identify the highest and lowest sales months for each location for the year 2023 to gain 
insights into their sales patterns, display the output in ascending order of location. 
In case of a tie display the latest month.

Table: stores
+-------------+-------------+
| COLUMN_NAME | DATA_TYPE   |
+-------------+-------------+
| store_id    | int         |
| store_name  | varchar(20) |
| location    | varchar(20) |
+-------------+-------------+
Table: transactions 
+------------------+-----------+
| COLUMN_NAME      | DATA_TYPE |
+------------------+-----------+
| customer_id      | int       |
| store_id         | int       |
| amount           | int       |
| transaction_date | date      |
| transaction_id   | int       |
+------------------+-----------+
*/

;with cte
as
(
	select 
		s.location,
		month(t.transaction_date) month_number,
		sum(t.amount) total_amount        
	from stores s
	join transactions t
	on t.store_id = s.store_id
	where year(t.transaction_date)  = 2023
	group by s.location,month(t.transaction_date)
)
,cte2
as
(
	select 
		* 
	 , rank() over(partition by location order by total_amount desc,month_number desc) high_amount_rnk
	 , rank() over(partition by location order by total_amount ,month_number desc) low_amount_rnk
	 from cte
) 
,cte3
as
(
	select * 
	from cte2
	where  low_amount_rnk =1
)
,cte4
as
(
	select * 
	from cte2
	where  high_amount_rnk =1
)
select 
	cte3.location,cte4.month_number as highest_sales_month
	,cte3.month_number as lowest_sales_month
from cte3 
join cte4
on cte4.location = cte3.location               
;