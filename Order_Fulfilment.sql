use coding_problems
go
/*
-- Create products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(10) NOT NULL,
    available_quantity INT NOT NULL
);

-- Create orders table with a foreign key referencing the products table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    product_id INT NOT NULL,
    order_date DATE NOT NULL,
    quantity_requested INT NOT NULL,
    CONSTRAINT FK_orders_products FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- Insert data into products table
INSERT INTO products (product_id, product_name, available_quantity) VALUES
(1, 'Product A', 10),
(2, 'Product B', 20),
(3, 'Product C', 15),
(4, 'Product D', 10),
(5, 'Product E', 12);

-- Insert data into orders table
INSERT INTO orders (order_id, product_id, order_date, quantity_requested) VALUES
(1, 1, '2024-01-01', 5),
(2, 1, '2024-01-02', 7),
(3, 2, '2024-01-03', 10),
(4, 2, '2024-01-04', 10),
(5, 2, '2024-01-05', 5),
(6, 3, '2024-01-06', 4),
(7, 3, '2024-01-07', 5),
(8, 3, '2024-01-08', 7),
(9, 4, '2024-01-08', 4),
(10, 4, '2024-01-09', 5),
(11, 4, '2024-01-10', 8),
(12, 4, '2024-01-11', 5),
(13, 5, '2024-01-01', 5),
(14, 5, '2024-01-02', 4),
(15, 5, '2024-01-03', 8),
(16, 1, '2024-01-12', 0),
(17, 2, '2024-01-12', 0),
(18, 3, '2024-01-12', 0),
(19, 4, '2024-01-12', 0),
(20, 5, '2024-01-12', 0);

You are given two tables: products and orders. 
The products table contains information about each product, including the product ID and available quantity in the warehouse. 
The orders table contains details about customer orders, including the order ID, product ID, order date, and quantity requested by the customer.

Write an SQL query to generate a report listing the orders that can be fulfilled based on the available inventory in the warehouse, 
following a first-come-first-serve approach based on the order date. 
Each row in the report should include the order ID, product name, quantity requested by the customer, 
quantity actually fulfilled, and a comments column as below:

If the order can be completely fulfilled then 'Full Order'.

If the order can be partially fulfilled then 'Partial Order'.

If order cannot be fulfilled at all then 'No Order' .
Display the output in ascending order of order id.

select *
from products

select *
from orders
*/
;with cte
as
(
  select 
    p.product_id,p.product_name,
    o.order_id,o.order_date,p.available_quantity,
    o.quantity_requested, 
    sum(o.quantity_requested) over(partition by p.product_id order by o.order_date,o.order_id rows between unbounded preceding and current row) qty_requested_total
  from products p
  join orders o
  on p.product_id = o.product_id
)
,cte2
as
(
  select 
    product_id,order_date,order_id,product_name,available_quantity,quantity_requested,
    qty_requested_total, 
    case
      when quantity_requested = 0 then quantity_requested
      when available_quantity > qty_requested_total then quantity_requested 
      when available_quantity = qty_requested_total then qty_requested_total - quantity_requested
      when available_quantity < qty_requested_total 
          and (available_quantity + quantity_requested - qty_requested_total) > 0 then available_quantity + quantity_requested - qty_requested_total
      else 0
    end
    [quantity_actually_fulfilled]
  from cte
  --where product_id IN ( 4,5)
)
select order_id , product_name , quantity_requested , [quantity_actually_fulfilled] qty_fulfilled ,   
  case 
    when [quantity_actually_fulfilled] = quantity_requested and quantity_requested > 0 then 'Full Order'
    when [quantity_actually_fulfilled] <> quantity_requested and [quantity_actually_fulfilled] > 0 then 'Partial Order'
    when [quantity_actually_fulfilled] = 0 then 'No Order'
  end comments
from cte2
order by order_id