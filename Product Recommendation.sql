/*
Product recommendation. Just the basic type (“customers who bought this also bought…”). That, in its simplest form, is an outcome of basket analysis. Write a SQL to find the product pairs which have been purchased together in same order along with the purchase frequency (count of times they have been purchased together). Based on this data Amazon can recommend frequently bought together products to other users.

Order the output by purchase frequency in descending order. Please make in the output first product column has id greater than second product column. 

 

Table: Product_orders (primary key : order_id)
+-------------+------------+
| COLUMN_NAME | DATA_TYPE  |
+-------------+------------+
| order_id    | int        |
| customer_id | int        |
| product_id  | varchar(2) |
+-------------+------------+

create table Product_orders
(
	order_id    int,
	customer_id int,
	product_id  varchar(2)
)





-- Create orders table
CREATE TABLE orders (
    order_id INT,
    customer_id INT,
    product_id VARCHAR(10)
);

-- Insert data into orders table
INSERT INTO Product_orders (order_id, customer_id, product_id) VALUES
(1, 1, 'p1'),
(1, 1, 'p2'),
(1, 1, 'p3'),
(2, 2, 'p1'),
(2, 2, 'p2'),
(2, 2, 'p4'),
(3, 1, 'p5'),
(3, 1, 'p6'),
(4, 3, 'p1'),
(4, 3, 'p3'),
(4, 3, 'p5'),
(5, 4, 'p2'),
(5, 4, 'p4'),
(5, 4, 'p1'),
(6, 5, 'p7'),
(6, 5, 'p2'),
(7, 6, 'p3'),
(7, 6, 'p3'),
(8, 7, 'p1');


select *
from Product_orders 

product_1 product_2 purchase_frequency
--------- --------- ------------------
p2        p1                         3
p3        p1                         2
p4        p1                         2
p4        p2                         2
p7        p2                         1
p5        p3                         1
p6        p5                         1
p5        p1                         1
p3        p2                         1
*/

select 
	o1.product_id as product_1 , o2.product_id as product_2 , count(*) purchase_frequency  
from Product_orders o1 
join Product_orders o2
on o1.order_id = o2.order_id    
where 1 =1
and o1.product_id > o2.product_id
group by o1.product_id , o2.product_id
order by purchase_frequency desc;

