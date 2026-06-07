-- Objective: Analyze sales data using SQL with filtering, aggregation, and business queries. 
-- Steps: 
-- 1.Load dataset into a SQL database. 
-- 2.Explore table (schema, sample data). 
-- 3.Apply WHERE filters (region, category, date, sales).
-- 4.Use GROUP BY for aggregations (sales, quantity, averages). 
-- 5.Sort and limit results (top products, top categories). 
-- 6.Solve use cases (monthly trends, top customers, duplicates). 
-- 7.Validate results (row counts, data quality). 
-- Output: SQL script / Notebook + query results + brief insights. 


-- 1.Load dataset into a SQL database. 
create database sales_analytics;
use sales_analytics;
select * from sample_superstore;
select * from sample_superstore
limit 5;

-- 2.Explore table (schema, sample data). 
describe sample_superstore;

select count(*) as total_rows
from sample_superstore;

select 
Order_ID,
Ship_Mode,
Customer_Name,
State,
Sales,
Quantity
from sample_superstore
where City = "Los Angeles";
-- 3.Apply WHERE filters (region, category, date, sales).
select 
Order_ID,
Ship_Mode,
Customer_Name,
Sales,
Quantity,
Profit
from sample_superstore
where Region = "East";

select 
Order_ID,
Ship_Mode,
Customer_Name,
State,
Sales,
Quantity
from sample_superstore
where Category = "Furniture";

select 
Order_ID,
Ship_Mode,
Customer_Name,
Quantity
from sample_superstore
where Order_Date >= 12/25/2017;


select 
Order_ID,
Ship_Mode,
Customer_Name,
Quantity
from sample_superstore
where Region = "East" AND Order_Date >= 12/25/2017;

-- 4.Use GROUP BY for aggregations (sales, quantity, averages). 
select 
Category,
sum(Sales) as Total_sales
from sample_superstore
group by Category;


select 
Region,
Avg(Sales) as Avg_sales
from sample_superstore
group by Region;

select 
City,
sum(Quantity) as Total_count
from sample_superstore
group by City;

select 
Category,
avg(Profit) as AVG_Profit
from sample_superstore
group by Category;

-- 5.Sort and limit results (top products, top categories). 
select 
Product_Name,
sum(Sales) as Total_sales
from sample_superstore
group by Product_name
order by Total_sales DESC
limit 5;

select 
Category,
sum(Profit) as Total_profit
from sample_superstore
group by Category
order by Total_profit DESC
limit 3;


-- 6.Solve use cases (monthly trends, top customers, duplicates).
select 
month(STR_TO_DATE(Order_Date, '%m/%d/%Y')) as Month_num,
sum(Sales) as Total_sales
from sample_superstore
group by month(STR_TO_DATE(Order_Date, '%m/%d/%Y'))
order by Month_num;

select 
Customer_Name,
sum(Sales) as Total_Sales
from sample_superstore
group by Customer_NAme
order by Total_Sales DESC
limit 10;

select 
Order_ID,
count(*) as Total_duplicates
from sample_superstore
group by Order_ID
having count(*) > 1;

-- 7.Validate results (row counts, data quality). 

select *
from sample_superstore
where Profit = NULL OR Sales= NULL OR Quantity = NULL;

select 
Order_ID,
Ship_Mode,
Customer_Name,
Quantity
from sample_superstore
where Profit < 0;

select 
Order_ID,
Ship_Mode,
Customer_Name,
Quantity
from sample_superstore
where Sales < 0;

select count(distinct Category) as Total_categories
from sample_superstore;

select count(distinct Customer_Name) as Total_customers
from sample_superstore;
