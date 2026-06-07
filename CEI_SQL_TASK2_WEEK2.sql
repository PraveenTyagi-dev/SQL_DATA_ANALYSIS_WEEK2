create database ShopEase;
use ShopEase;
CREATE TABLE customers ( 
    customer_id   INT           PRIMARY KEY, 
    first_name    VARCHAR(50)   NOT NULL, 
    last_name     VARCHAR(50)   NOT NULL, 
    email         VARCHAR(100)  UNIQUE NOT NULL, 
    city          VARCHAR(50)   NOT NULL, 
    state         VARCHAR(50)   NOT NULL, 
    join_date     DATE          NOT NULL, 
    is_premium    BOOLEAN       DEFAULT FALSE 
); 
 
-- Index for filtering by city/state 
CREATE INDEX idx_customers_city ON customers(city); 
CREATE INDEX idx_customers_state ON customers(state); 


CREATE TABLE products ( 
    product_id    INT           PRIMARY KEY, 
    product_name  VARCHAR(100)  NOT NULL, 
    category      VARCHAR(50)   NOT NULL, 
    brand         VARCHAR(50)   NOT NULL, 
    unit_price    DECIMAL(10,2) NOT NULL  CHECK (unit_price > 0), 
    stock_qty     INT           NOT NULL  DEFAULT 0  CHECK (stock_qty >= 0) 
); 
 
-- Index for filtering by category 
CREATE INDEX idx_products_category ON products(category); 

CREATE TABLE orders ( 
    order_id      INT           PRIMARY KEY, 
    customer_id   INT           NOT NULL, 
    order_date    DATE          NOT NULL, 
    status        VARCHAR(20)   NOT NULL  DEFAULT 'Pending' 
                  CHECK (status IN ('Pending','Shipped','Delivered','Cancelled')), 
    total_amount  DECIMAL(12,2) NOT NULL  CHECK (total_amount >= 0), 
     
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) 
); 
 
-- Index for date-based filtering and sorting 
CREATE INDEX idx_orders_date ON orders(order_date); 
CREATE INDEX idx_orders_status ON orders(status); 

CREATE TABLE order_items ( 
    item_id       INT           PRIMARY KEY, 
    order_id      INT           NOT NULL, 
    product_id    INT           NOT NULL, 
    quantity      INT           NOT NULL  CHECK (quantity > 0), 
    unit_price    DECIMAL(10,2) NOT NULL  CHECK (unit_price > 0), 
    discount_pct  DECIMAL(5,2)  DEFAULT 0 CHECK (discount_pct BETWEEN 0 AND 100), 
     
    FOREIGN KEY (order_id)   REFERENCES orders(order_id), 
    FOREIGN KEY (product_id) REFERENCES products(product_id) 
); 

INSERT INTO customers VALUES 
(101, 'Aarav',  'Sharma', 'aarav.s@email.com',  'Mumbai',    'Maharashtra', '2024-01-15', TRUE), 
(102, 'Priya',  'Patel',  'priya.p@email.com',  'Ahmedabad', 'Gujarat',     '2024-02-20', FALSE), 
(103, 'Rohan',  'Gupta',  'rohan.g@email.com',  'Delhi',     'Delhi',       '2024-03-10', TRUE), 
(104, 'Sneha',  'Reddy',  'sneha.r@email.com',  'Hyderabad', 'Telangana',   '2024-04-05', FALSE), 
(105, 'Vikram', 'Singh',  'vikram.s@email.com', 'Jaipur',    'Rajasthan',   '2024-05-12', TRUE), 
(106, 'Ananya', 'Iyer',   'ananya.i@email.com', 'Chennai',   'Tamil Nadu',  '2024-06-18', FALSE), 
(107, 'Karan',  'Mehta',  'karan.m@email.com',  'Pune',      'Maharashtra', '2024-07-22', TRUE), 
(108, 'Divya',  'Nair',   'divya.n@email.com',  'Kochi',     'Kerala',      '2024-08-30', FALSE); 

INSERT INTO products VALUES 
(201, 'Wireless Earbuds',     'Electronics', 'BoAt',          1499.00, 250), 
(202, 'Cotton T-Shirt',       'Clothing',    'Levis',         799.00,  500), 
(203, 'Smart Watch',          'Electronics', 'Noise',         2999.00, 150), 
(204, 'Running Shoes',        'Clothing',    'Nike',          4599.00, 120), 
(205, 'Bluetooth Speaker',    'Electronics', 'JBL',           3499.00, 200), 
(206, 'Bedsheet Set',         'Home',        'Spaces',        1299.00, 300), 
(207, 'Laptop Stand',         'Electronics', 'AmazonBasics',  899.00,  180), 
(208, 'Cushion Covers (Set)', 'Home',        'HomeCenter',    599.00,  400); 


INSERT INTO orders VALUES 
(1001, 101, '2024-08-01', 'Delivered',  4498.00), 
(1002, 102, '2024-08-03', 'Delivered',  799.00), 
(1003, 103, '2024-08-05', 'Shipped',    7498.00), 
(1004, 101, '2024-08-10', 'Delivered',  3499.00), 
(1005, 104, '2024-08-12', 'Cancelled',  2999.00), 
(1006, 105, '2024-08-15', 'Delivered',  5898.00), 
(1007, 106, '2024-08-18', 'Pending',    1299.00), 
(1008, 103, '2024-08-20', 'Delivered',  899.00), 
(1009, 107, '2024-08-25', 'Shipped',    6098.00), 
(1010, 108, '2024-08-28', 'Delivered',  1598.00); 


INSERT INTO order_items VALUES 
(5001, 1001, 201, 2, 1499.00, 0), 
(5002, 1001, 207, 1, 899.00,  10), 
(5003, 1002, 202, 1, 799.00,  0), 
(5004, 1003, 203, 1, 2999.00, 0), 
(5005, 1003, 204, 1, 4599.00, 5), 
(5006, 1004, 205, 1, 3499.00, 0), 
(5007, 1005, 203, 1, 2999.00, 0), 
(5008, 1006, 201, 1, 1499.00, 10), 
(5009, 1006, 204, 1, 4599.00, 5), 
(5010, 1007, 206, 1, 1299.00, 0), 
(5011, 1008, 207, 1, 899.00,  0), 
(5012, 1009, 205, 1, 3499.00, 0), 
(5013, 1009, 208, 2, 599.00,  15), 
(5014, 1010, 206, 1, 1299.00, 0), 
(5015, 1010, 208, 1, 599.00,  0);

-- Section A — SQL Basics (SELECT, Constraints, Primary Keys) 
-- Q1. Write a query to display all columns and rows from the customer's table. 
select * from customers;

-- Q2. Retrieve only the first_name, last_name, and city of all customers.
select first_name,
last_name,
city
from customers;
-- Q3. List all unique categories available in the products table.
select distinct category as Category_name
from products; 
-- Q4. Identify the Primary Key of each table in the schema. Explain why a Primary Key must be unique and NOT NULL. 
-- | Table Name    | Primary Key   |
-- | ------------- | ------------- |
-- | `customers`   | `customer_id` |
-- | `products`    | `product_id`  |
-- | `orders`      | `order_id`    |
-- | `order_items` | `item_id`     |

-- A Primary Key is used to uniquely identify each record (row) in a table.
-- 1. UNIQUE
-- Every value in the primary key column must be different.
-- This prevents duplicate records to be stored in the dataset.
-- 2. NOT NULL
-- A primary key cannot contain NULL values.
-- Because Every row must have an identifier.

-- Q5. What constraints are applied to the email column in the customers table? What would happen if you tried to insert a duplicate email?
-- In the customers table, the email column has these constraints:
-- email VARCHAR(100) UNIQUE NOT NULL
-- What happens if a duplicate email is inserted?
-- Example:
INSERT INTO customers
VALUES (1,'Rahul','Sharma','rohan.g@email.com',
        'Jaipur','Rajasthan','2025-01-01',TRUE);
      --  This will produce an error like:

-- Duplicate entry 'rahul@gmail.com' for key 'email'
-- Q6. Try inserting a product with unit_price = -50. What happens and which constraint prevents it? Write both the INSERT statement and explain the error.       
insert into products
VALUES
(101, 'Wireless Mouse', 'Electronics', 'Logitech', -50, 20);
-- What Happens?
-- The insertion is failed and SQL is generating an error because the unit_price cannot be negative.
-- eror : check constraint 'product_chk_1' is voilated.
-- Constraint That Prevents It->
-- In the products table:

-- unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price > 0) 


-- Section B — Filtering & Optimization (WHERE, Indexes)
    
-- Q7. Retrieve all orders with status = 'Delivered'. 
select * from orders 
where status = 'Delivered';

-- Q8. Find all products in the 'Electronics' category with a unit_price greater than ₹2000. 
select * 
from products
where category = 'Electronics'
And unit_price>2000;

-- Q9. List all customers who joined in the year 2024 and belong to the state 'Maharashtra'. 
SELECT *
FROM customers
WHERE state = 'Maharashtra'
AND join_date BETWEEN '2024-01-01' AND '2024-12-31';

-- Q10. Find all orders placed between '2024-08-10' and '2024-08-25' (inclusive) that are NOT cancelled. 
select * 
from orders
where status <> 'Cancelled'
having order_date between '2024-08-10' and '2024-08-25';

-- Q11. Explain what the index idx_orders_date does. How would it improve the performance of a query that filters orders by order_date? Write a sample query that would benefit from this index.
-- CREATE INDEX idx_orders_date ON orders(order_date);
-- This index creates a sorted structure on the order_date column of the orders table.

-- It helps the database to Quickly locate rows based on dates and Avoid scanning the entire table 
-- How does it improve performance?
-- Without the index:
-- SQL performs a Full Table Scan.
-- Every row is checked one by one.

-- With the index:
-- SQL directly jumps to matching dates using the index which results in  Faster retrieval, especially for large tables
-- Sample Query Benefiting from This Index
SELECT *
FROM orders
WHERE order_date = '2024-08-15';
-- Q12. If you run: SELECT * FROM customers WHERE YEAR(join_date) = 2024; — would the index on join_date be used? Explain why or why not, and rewrite the query to be index-friendly (SARGable). 
SELECT * 
FROM customers 
WHERE YEAR(join_date) = 2024;

-- This query is not using the index because :
-- The function YEAR() is applied to the indexed column join_date.
-- SQL must calculate YEAR(join_date) for every row first.
-- Because of this, the index cannot be used efficiently.
-- That is called a non-SARGable query.

-- SARGable means:

-- "Search ARGument ABLE"
-- A query is SARGable when SQL can efficiently use indexes.
-- Index-Friendly (SARGable) Rewrite
select *
from customers
where join_date >= '2024-01-01'
and join_date < '2025-01-01';

-- Section C — Aggregation (GROUP BY, SUM, COUNT, AVG, MIN, MAX) 


-- Q13. Count the total number of orders in the orders table. 
select count(*) as total_orders
from orders;
-- Q14. Find the total revenue (SUM of total_amount) from all 'Delivered' orders. 
select
sum(total_amount) as Total_revenue_of_delivered_orders
from orders
where status = 'Delivered';
-- Q15. Calculate the average unit_price of products in each category. 
select 
category,
avg(unit_price) as average_Unit_price
from products
group by category;
-- Q16. For each order status, find the count of orders and the total revenue. Sort the result by total revenue in descending order. 
select 
status,
count(*) as total_orders,
sum(total_amount) as total_revenue
from orders
group by status
order by total_revenue desc;
-- Q17. Find the most expensive (MAX) and cheapest (MIN) product in each category. 
select 
category,
max(unit_price) as most_expensive,
min(unit_price) as cheapest
from products
group by category;
-- Q18. List all product categories where the average unit_price is greater than ₹2000. (Hint: Use HAVING clause) 
select 
category,
avg(unit_price) as avg_category_price
from products
group by category
having avg(unit_price)>2000;

-- Section D — Joins & Relationships 

-- Q19. Write an INNER JOIN query to display each order along with the customer's first_name and last_name. Show: order_id, order_date, first_name, last_name, total_amount. 
select
o.order_id,
o.order_date,
c.first_name,
c.last_name,
o.total_amount
from orders o
inner join customers c
on o.customer_id = c.customer_id;
-- Q20. Using a LEFT JOIN, list ALL customers and their orders (if any). Customers with no orders should still appear with NULL values for order columns. 
select
c.customer_id,
c.first_name,
c.last_name,
o.order_id,
o.order_date,
o.total_amount
from orders o
left join customers c
on o.customer_id = c.customer_id;
-- Q21. Write a query using JOINs across three tables (orders → order_items → products) to show: order_id, product_name, quantity, unit_price, and discount_pct for each order item. 
select
o.order_id,
p.product_name,
z.quantity,
z.unit_price,
z.discount_pct
from orders o
join order_items z 
on o.order_id = z.order_id
join products p
on z.product_id = p.product_id;
-- Q22. Explain the difference between LEFT JOIN and RIGHT JOIN with an example from this schema. When would you use a FULL OUTER JOIN? 
-- LEFT JOIN

-- it Returns:
-- All rows from the left table
-- Matching rows from the right table
select *
from customers c
left join orders o
On c.customer_id = o.customer_id;

-- RIGHT JOIN

-- it Returns:
-- All rows from the right table
-- Matching rows from the left table
select * from customers c
right join orders o
On c.customer_id = o.customer_id;
-- When would you use FULL OUTER JOIN?
-- FULL OUTER JOIN is used when we require:

-- All rows from both tables
-- Matching rows where possible
-- Non-matching rows filled with NULL
-- Q23. Identify all Foreign Key relationships in the schema. Explain what would happen if you tried to insert an order with customer_id = 999 (which doesn't exist in customers).
 
-- Foreign Keys:
-- 1. orders.customer_id
-- FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
-- One customer → Many orders
-- 2. order_items.order_id
-- FOREIGN KEY (order_id) REFERENCES orders(order_id)
-- Relationship:
-- One order → Many order items
-- 3. order_items.product_id
-- FOREIGN KEY (product_id) REFERENCES products(product_id)
-- Relationship:
-- One product → Many order items

-- What happens if we insert an order with customer_id = 999?
Insert into orders
VALUES
(101, 999, '2024-08-15', 'Pending', 5000);
-- Result:
-- The insertion will fail.
-- It shows an error like cannot add or update a child row: a foreign key constraint fails.
-- Reason:
-- customer_id = 999 does not exist in the customers table.
-- The Foreign Key constraint:

-- FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
-- it ensures that every order must belong to a valid customer only


-- Section E — Advanced Concepts (CASE, ACID, Transactions) 

-- Q24. Write a query using CASE to classify products into price tiers: 
  -- • 'Budget'    → unit_price < 1000 
  -- • 'Mid-Range' → unit_price BETWEEN 1000 AND 3000 
  -- • 'Premium'   → unit_price > 3000 
-- Display: product_name, unit_price, price_tier. 
select 
product_name ,
unit_price,
case
 when unit_price<1000 then 'Budget'
 when unit_price between 1000 and 3000 then 'Mid-Range'
 when unit_price>3000 then 'Premium'
end as price_tier
from products;
-- Q25. Using a CASE statement inside an aggregate function, count how many orders are 'Delivered' vs 'Not Delivered' (all other statuses). Display the result in a single row. 
select 
sum(case 
      when status = 'Delivered' then 1
      else 0
      end) as Orders_delivered,
sum(case
      when status <> 'Delivered' then 1
      else 0
      end) as Not_delivered
from orders;
-- Q26. Explain each letter of ACID: 
  -- • A – Atomicity 
  -- • C – Consistency 
  -- • I – Isolation 
  -- • D – Durability 
-- Give a real-world example (e.g., bank transfer) showing why each property is important. 

-- A — Atomicity
-- Meaning
-- Atomicity means A transaction is treated as a single unit:
-- Either all operations succeed
-- Or all fail together
-- Bank Transfer Example:
-- Suppose ₹5000 is transferred:
-- Deduct from Account A
-- Add to Account B

-- If the system crashes after deduction but before addition:
-- Money would disappear
-- Atomicity ensures:
-- Either both steps happen
-- Or neither happens

-- C — Consistency
-- Meaning
-- A transaction must keep the database in a valid state.
-- IN this Rules, constraints, and relationships must remain correct.

-- For Example:
-- If a product stock cannot be negative:
-- CHECK (stock_qty >= 0)
-- Then A transaction trying to reduce stock below zero will fail.
-- Means Consistency prevents invalid data.

-- I — Isolation
-- Meaning
-- Isolation means Multiple transactions running simultaneously should not interfere with each other.
-- Example
-- If Two users trying to buy the last product simultaneously:
-- Without isolation:
-- Both may purchase it incorrectly
-- Isolation ensures:
-- That Transactions behave independently
-- Data conflicts are controlled

-- D — Durability
-- Meaning
-- It means Once a transaction is committed, changes are permanently saved.
-- Even if:
-- Power fails or
-- System crashes
-- the committed data remains(safe).
-- Example

-- After a successful bank transfer:
-- Money transfer must remain recorded permanently in database.

-- Q27. Write a SQL transaction that does the following atomically: 
--   1. Insert a new order (order_id=1011, customer_id=102, today's date, 'Pending', 1598.00) 
--   2. Insert two order items for that order 
--   3. Update the stock_qty of the purchased products 
--   4. If any step fails, ROLLBACK the entire transaction. Otherwise, COMMIT. 
-- Write the complete BEGIN...COMMIT/ROLLBACK block. 

start transaction;
insert into orders 
value
(1011,102,current_date,'Pending',1598.00);
insert into order_Items
value
(5020,1011,201,2,899.0,0),
(5019,1011,202,1,999.0,5.0);
update products
set stock_qty = stock_qty-1
where product_id=201;
update products
set stock_qty = stock_qty-1
where product_id=202;

commit;


-- here if any step fails?
-- then we execute:
-- ROLLBACK;
-- which undoes ALL changes made during the transaction

-- for example-
-- START TRANSACTION;
-- -- SQL statements here
-- IF error occurs THEN
--     ROLLBACK;
-- ELSE
--     COMMIT;
-- END IF;