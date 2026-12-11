use coding_problems
go

/*
You are given a products table where a new row is inserted every time the price of a product changes. 
Additionally, there is a transaction table containing details such as order_date and product_id for each order.

Write an SQL query to calculate the total sales value for each product, 
considering the cost of the product at the time of the order date, 
display the output in ascending order of the product_id.

exp out:
product_id | total_sales |
+------------+-------------+
|        100 |         510 |
|        101 |        4700 |
|        102 |         190 |
|        103 |         430 |
|        104 |         500 |
|        105 |         300 |
|        106 |         260 |
|        107 |         900 |
|        108 |         190 |
|        109 |          80 

Table: products
+-------------+-----------+
| COLUMN_NAME | DATA_TYPE |
+-------------+-----------+
| product_id  | int       |
| price       | int       |
| price_date  | date      |
+-------------+-----------+
Table: orders 
+-------------+-----------+
| COLUMN_NAME | DATA_TYPE |
+-------------+-----------+
| order_id    | int       |
| order_date  | date      |
| product_id  | int       |


-- Create products table
CREATE TABLE dynamic_products (
    product_id INT,
    price_date DATE,
    price INT
);

-- Insert data into products table
INSERT INTO dynamic_products (product_id, price_date, price) VALUES
(100, '2024-01-01', 150),
(100, '2024-01-21', 170),
(100, '2024-02-01', 190),
(101, '2024-01-01', 1000),
(101, '2024-01-27', 1200),
(101, '2024-02-05', 1250),
(102, '2024-01-01', 50),
(102, '2024-01-15', 60),
(102, '2024-02-01', 80),
(103, '2024-01-01', 200),
(103, '2024-01-18', 230),
(104, '2024-01-03', 500),
(104, '2024-02-01', 550),
(105, '2024-01-10', 300),
(106, '2024-01-05', 120),
(106, '2024-01-25', 140),
(107, '2024-02-01', 900),
(108, '2024-01-04', 160),
(108, '2024-02-06', 190),
(109, '2024-01-02', 40);


-- Create orders table
CREATE TABLE dynamic_orders (
    order_id INT,
    order_date DATE,
    product_id INT
);

-- Insert data into orders table
INSERT INTO dynamic_orders (order_id, order_date, product_id) VALUES
(1, '2024-01-05', 100),
(2, '2024-01-21', 100),
(3, '2024-02-20', 100),
(4, '2024-01-07', 101),
(5, '2024-02-04', 101),
(6, '2024-02-05', 101),
(7, '2024-02-10', 101),
(8, '2024-01-02', 102),
(9, '2024-01-16', 102),
(10, '2024-02-10', 102),
(11, '2024-01-10', 103),
(12, '2024-01-25', 103),
(13, '2024-01-20', 104),
(14, '2024-02-03', 105),
(15, '2024-01-06', 106),
(16, '2024-01-28', 106),
(17, '2024-02-05', 107),
(18, '2024-02-08', 108),
(19, '2024-01-03', 109),
(20, '2024-01-15', 109);


*/

;with cte
as
(
  select product_id,	price_date valid_from,
  lead(price_Date,1,'9999-12-31') over(partition by product_id order by price) valid_till,price
  from dynamic_products
)
select c.product_id as product_id ,sum(price) as  total_sales 
from cte c
join dynamic_orders d
on c.product_id = d.product_id
where d.order_date >= valid_from and d.order_date < valid_till
--and c.product_id = 101
group by c.product_id
order by c.product_id
