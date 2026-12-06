/*
Write a query to find workaholics employees.  
Workaholics employees are those who satisfy at least one of the given criterions:

1- Worked for more than 8 hours a day for at least 3 days in a week. 
2- worked for more than 10 hours a day for at least 2 days in a week. 
You are given the login and logout timings of all the employees for a given week. 
Write a SQL to find all the workaholic employees along with the criterion 
that they are satisfying (1,2 or both), display it in the order of increasing employee id 

-- Create table structure
CREATE TABLE employees (
    emp_id INT,
    login DATETIME,
    logout DATETIME
);

-- Insert data
INSERT INTO employees (emp_id, login, logout) VALUES
(100, '2024-02-19 09:15:00.000', '2024-02-19 18:20:00.000'),
(100, '2024-02-20 09:05:00.000', '2024-02-20 17:00:00.000'),
(100, '2024-02-21 09:00:00.000', '2024-02-21 17:10:00.000'),
(100, '2024-02-22 10:00:00.000', '2024-02-22 16:55:00.000'),
(100, '2024-02-23 10:30:00.000', '2024-02-23 19:15:00.000'),

(200, '2024-02-19 08:00:00.000', '2024-02-19 18:20:00.000'),
(200, '2024-02-20 09:00:00.000', '2024-02-20 16:30:00.000'),
(200, '2024-02-21 09:15:00.000', '2024-02-21 19:20:00.000'),
(200, '2024-02-22 11:00:00.000', '2024-02-22 17:05:00.000'),
(200, '2024-02-23 09:30:00.000', '2024-02-23 17:20:00.000'),

(300, '2024-02-19 07:00:00.000', '2024-02-19 18:15:00.000'),
(300, '2024-02-20 09:00:00.000', '2024-02-20 19:10:00.000'),
(300, '2024-02-21 09:15:00.000', '2024-02-21 18:20:00.000'),
(300, '2024-02-22 11:00:00.000', '2024-02-22 17:00:00.000'),
(300, '2024-02-23 09:30:00.000', '2024-02-23 16:30:00.000'),

(400, '2024-02-19 09:00:00.000', '2024-02-19 18:30:00.000'),
(400, '2024-02-20 09:00:00.000', '2024-02-20 18:10:00.000'),
(400, '2024-02-21 09:00:00.000', '2024-02-21 18:20:00.000'),
(400, '2024-02-22 09:30:00.000', '2024-02-22 16:00:00.000'),
(400, '2024-02-23 10:00:00.000', '2024-02-23 16:00:00.000');

*/

;
with cte
as
(
	select 
		* , DATEDIFF(minute,login, logout) / 60.00 work_hours
	from employees
	where DATEDIFF(minute,login, logout) / 60.00 > 8
)
select 
	emp_id, 
		case 
			when
				sum(case when work_hours > 10 then 1 else 0 end   )>=2 
				and sum(case when work_hours > 8 then 1 else 0 end   )>=3
				
				then 'Both'
				when 
				sum(case when work_hours > 8 then 1 else 0 end   )>=3 then '1' else '2 ' 
		end criterion
							
from cte
group by emp_id
order by emp_id

