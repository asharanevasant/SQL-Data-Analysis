
/*

Given two tables: income_tax_dates and users, write a query to identify users who either filed their income tax returns late or completely skipped filing for certain financial years.

A return is considered late if the return_file_date is after the file_due_date.
A return is considered missed if there is no entry for the user in the users table for a given financial year (i.e., the user did not file at all).
Your task is to generate a list of users along with the financial year for which they either filed late or missed filing, and also include a comment column specifying whether it is a 'late return' or 'missed'. The result should be sorted by financial year in ascending order.

 

Table: income_tax_dates
+-----------------+------------+
| COLUMN_NAME     | DATA_TYPE  |
+-----------------+------------+
| financial_year  | varchar(4) |
| file_start_date | date       |
| file_due_date   | date       |
+-----------------+------------+
Table: users
+------------------+------------+
| COLUMN_NAME      | DATA_TYPE  |
+------------------+------------+
| user_id          | int        |
| financial_year   | varchar(4) |
| return_file_date | date       |
+------------------+------------+



-- Create income_tax_dates table
CREATE TABLE income_tax_dates (
    financial_year VARCHAR(4),
    file_start_date DATE,
    file_due_date DATE
);

-- Create users table
CREATE TABLE users (
    user_id INT,
    financial_year VARCHAR(4),
    return_file_date DATE
);

-- Insert data into income_tax_dates table
INSERT INTO income_tax_dates (financial_year, file_start_date, file_due_date) VALUES
('FY20', '2020-05-01', '2020-08-31'),
('FY21', '2021-06-01', '2021-09-30'),
('FY22', '2022-05-05', '2022-08-29'),
('FY23', '2023-05-05', '2023-08-31');

-- Insert data into users table
INSERT INTO users (user_id, financial_year, return_file_date) VALUES
(1, 'FY20', '2020-05-10'),
(1, 'FY21', '2021-10-10'),
(1, 'FY23', '2023-08-20'),
(2, 'FY20', '2020-05-15'),
(2, 'FY21', '2021-09-10'),
(2, 'FY22', '2022-08-20'),
(2, 'FY23', '2023-10-10'),
(3, 'FY20', '2020-06-20'),
(3, 'FY22', '2022-07-10'),
(3, 'FY23', '2023-09-20'),
(1, 'FY24', '2024-07-10'),
(2, 'FY24', '2024-08-12');

user_id     financial_year comment    
----------- -------------- -----------
          1 FY21           late return
          3 FY21           missed     
          1 FY22           missed     
          2 FY23           late return
          3 FY23           late return

*/


;with users_all_fy
as
(
  select u.user_id, itd.financial_year, itd.file_due_date
  from users u
  cross join income_tax_dates itd
  group by u.user_id, itd.financial_year,itd.file_due_date
)
select f.user_id,f.financial_year, case when u.financial_year is NULL then 'missed' else 'late return' end comment
from users_all_fy f
left join users u
on u.user_id = f.user_id
and u.financial_year = f.financial_year
where u.financial_year is NULL
or u.return_file_date > f.file_due_date
order by f.financial_year