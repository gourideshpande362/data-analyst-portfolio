create database superstore;
#use - to understand which database to use
use superstore;
select count(*) from sales;

-- SQL Beginner Practice Questions
-- SELECT
-- Display all columns from the Superstore table.
select * from sales;

-- SELECT specific columns
-- Display the Order ID, Customer Name, Category, and Sales for all orders.
select  `Order ID` , `Customer Name`,Category, Sales from sales;

-- WHERE
-- Find all orders where the Category is Furniture.
select * from sales where Category = 'Furniture';

-- WHERE with numbers
-- Find all orders where Sales is greater than 500.
select * from sales where Sales > 500 order by sales asc;

-- AND condition
-- Find all orders where the Category is Technology and Profit is greater than 100.
select * from sales where Category = 'Technology' and Profit > 100;

-- OR condition
-- Find all orders where the Region is West or East.
select * from sales where Region in ('West' , 'East');

-- ORDER BY
-- Display the Product Name, Sales, and Profit, sorted by Sales from highest to lowest.
select `Product Name`, Sales , Profit from sales order by Sales desc;

-- DISTINCT
-- Find the unique values of Category available in the dataset.
select distinct Category from sales ;
select count(distinct `Sub-Category`) from sales;

-- Aggregate function
-- Calculate the total Sales from all orders.
select sum(Sales) as total_sales from sales; 

-- GROUP BY
-- Calculate the total Sales for each Category and display the results category-wise.
select Category , sum(Sales) as ttl_sales from sales
group by Category;


-- 10 Intermediate SQL Questions
-- Category-wise Sales & Profit
-- Find the total Sales, total Profit, and average Discount for each Category. Display the results category-wise.
select  Category, sum(Sales) as total_sales , sum(Profit) as total_profit , avg(Discount) as avg_discount from sales
 group by Category;

-- Region Performance
-- Find the total Sales and total Profit for each Region. Sort the results by total Profit from highest to lowest.
select region, sum(Sales) as total_sales , sum(Profit) as Profit from sales group by Region order by Profit desc;

-- Sub-Category Analysis
-- Find the top 5 Sub-Categories based on total Sales.
select `Sub-Category` , sum(Sales) as Sales  from sales group by `Sub-Category` order by Sales desc limit 5;

-- Customers with High Sales
-- Calculate the total Sales for each Customer Name and display only customers whose total Sales are greater than 5,000.
select `Customer Name`, round(sum(Sales),2) as Sales from sales group by `Customer Name` having Sales > 5000;

-- Average Order Value
-- Calculate the average Sales per order for each Segment.
select Segment, round(sum(Sales) / count(distinct `Order ID`), 2) as avg_order_value
 from sales group by Segment;

-- Profitable Products
-- Find products where the total Profit is greater than 1,000. Display Product Name, total Sales, and total Profit.
select `Product Name` , sum(Sales) as sales , sum(Profit) as profit from sales group by `Product Name` having  profit > 1000;

-- Discount Analysis
-- Find the average Discount for each Category and display only categories where the average Discount is greater than 15%.
select Category, round(avg(Discount),2) as Discount  from sales group by Category having Discount > 0.15 ;

-- Profitability Classification
-- Using a CASE statement, classify each order into:
-- High Profit → Profit >= 100
-- Low Profit → Profit between 0 and 99
-- Loss → Profit < 0
-- Display Order ID, Product Name, Sales, Profit, and the new classification.
select `Order ID` , `Sub-Category` , Sales , Profit , case
when Profit >= 100 then "High Profit" 
when Profit >= 0 and Profit < 100 then "Low Profit"
else "Loss" end Classification from sales ;


-- Category with Highest Sales
-- Find the Category that has the highest total Sales using GROUP BY and either a subquery or ORDER BY with LIMIT/TOP.
select Category, sum(Sales) from sales group by Category order by sum(Sales) desc limit 1;

-- Customers with Multiple Orders
-- Find customers who have placed more than 5 orders. Display Customer Name and the number of orders placed.
select `Customer Name`, count( distinct  `Order ID`) as ttl_orders from sales  
group by `Customer Name`  having ttl_orders > 5 order by ttl_orders desc;


-- Unique customers, sales and profit by city (top 10)
select City , count(distinct `Customer ID` ) as customer ,
round(sum(Sales), 2) as total_sales, round(sum(Profit), 2) as total_profit from sales 
group by City 
order by customer desc
limit 10;

select * from sales limit 10;                 -- what do rows look like?
select count(*) from sales;                   -- how many rows? 9683

-- set sql_safe_updates = 0;
-- update sales
-- set `Order Date` = str_to_date(`Order Date`, '%d-%m-%Y'),
--     `Ship Date`  = str_to_date(`Ship Date`, '%d-%m-%Y');
    
-- alter table sales
-- modify `Order Date` date,
-- modify `Ship Date` date;

select min(`Order Date`), max(`Order Date`) from sales;   -- what time range?
select count(distinct `Customer ID`) from sales;          -- how many customers? 793

-- 1.a. find customers with highest sales  of top 10
select `Customer Name` , round(sum(Sales),2) as total_sales ,
 round(sum(Profit),2) as total_profit from sales 
 group by `Customer Name`
order by total_sales  desc limit 10;

-- 1.b. find customers with highest  profit of top 10
select `Customer Name` , round(sum(Sales),2) as total_sales ,
 round(sum(Profit),2) as total_profit from sales 
 group by `Customer Name`
order by total_profit  desc limit 10;

-- 2. total profit and sales  by region 
select Region , round(sum(Profit),2) as Total_profit , round(sum(Sales),2) as Total_sales from sales 
group by Region
order by Total_profit desc;

-- 3. sales per month 
select year(`Order Date`) as yr ,month(`Order Date`) as mth, round(sum(Sales),2) as Total_sales from sales
group by yr , mth
order by yr , mth;

-- 4. sales and profit by state 
select State, round(sum(Sales),2) as Total_sales, round(sum(Profit),2) as Total_Profit from sales 
group by State
order by Total_Profit desc;

-- 5. sales and profit , profit margin by sub category 
select `Sub-Category` , round(sum(Sales),2) as total_sales , round(sum(Profit),2) as total_profit ,
round(sum(Profit) / sum(Sales)*100 , 2) as Profit_Margin from sales
group by `Sub-Category`
order by Profit_Margin desc;

-- 6. quantity sold by state 
select State , sum(Quantity)  as Total_quantity from sales  group by State
order by Total_quantity desc;

-- 7. total unique customers by segment 
select count(distinct `Customer ID`) as Total_customers , Segment from sales group by Segment 
order by Total_customers desc;

-- 8. unique  count by product id 
select count(distinct `Product ID`) as Total_Products from sales;

-- 9. quantity sold , sales ,profit  per year 
select year(`Order Date`) as yr, sum(Quantity) as Total_quantity ,
 round(sum(Sales),2) as Total_sales,
 round(sum(Profit),2) as Total_profit from sales
group by yr
order by yr ;

-- 10. sales and profit by ship mode , avg shipping days per ship mode
select `Ship Mode` , round(sum(Sales),2) as Total_sales,
 round(sum(Profit),2) as Total_profit ,
 round(avg(datediff(`Ship Date` , `Order Date`)),2) as avg_ship_days from sales 
 group by `Ship Mode`;
 
--  11. lowest profit by sub category
select `Sub-Category` , round(sum(Profit),2) as Ttl_profit from sales
group by `Sub-Category` 
order by  Ttl_profit asc limit 5;


-- CTE stands for Common Table Expression. It's a temporary, named result that you define at the top 
-- of a query with WITH, then use like a table in the main query. It exists only while that query runs.
-- Think of it as giving a name to a sub-step so the query reads 
-- top to bottom instead of being nested inside itself.

-- A1. Profit margin by region (two CTEs).
with s as ( select Region , round(sum(Sales),2) as total_sales  from sales group by Region ) , 
p as ( select Region , round(sum(Profit),2) as total_profit from sales group by Region )
select s.Region, s.total_sales, p.total_profit,
       round(p.total_profit / s.total_sales * 100, 2) as profit_margin_pct
from s join p on s.Region = p.Region
order by profit_margin_pct desc;

-- A2. Category share of total sales.
with cat_sales as ( select Category , round(sum(Sales),2) as total_sales from sales group by Category )
select Category , round(total_sales ,2) as total_sales ,
round(total_sales / sum(total_sales ) over() * 100 , 2) as pct_of_total 
from cat_sales
order by pct_of_total desc;

-- A3. Rank customers by total sales.
select `Customer Name` , round(sum(Sales),2) as total_sales , rank() over ( order by sum(Sales) desc) as sales_rnk ,
 dense_rank() over ( order by sum(Sales) desc) as sales_densernk from Sales
 group by `Customer Name`
 order by sales_rnk  limit 10
;

-- A4. Top 3 products in each category by sales.
with product_sales as (select Category , `Product Name` , round(sum(Sales),2) as total_sales 
from sales group by Category , `Product Name`),
ranked as ( select Category ,`Product Name`, total_sales , row_number() over
 (partition by Category order by total_sales desc) as rn from product_sales ) 
 select * from ranked 
 where rn <=3
 order by Category , rn;

-- A5. Split customers into 4 quartiles by total sales and count each group
with customer_sales as(select `Customer ID` , `Customer Name` , round(sum(Sales),2) as total_sales 
from sales group by  `Customer ID` , `Customer Name`),
quartiles as(select `Customer ID` , `Customer Name` , total_sales ,
 ntile(4) over (order by total_sales desc ) as quartile  from customer_sales )
 select quartile,
       count(*) as customers,
       round(min(total_sales), 2) as min_sales,
       round(max(total_sales), 2) as max_sales,
       round(sum(total_sales), 2) as group_sales
from quartiles
group by quartile
order by quartile;

-- A6. Year-over-year sales growth.
with yearly_sales as (select year( `Order Date`) as yr , round(sum(Sales),2) as total_sales
 from sales group by yr )
select yr , total_sales , lag(total_sales) over (order by yr ) as prev_yr_sales,
round((total_sales - lag(total_sales) over(order by yr)) / lag(total_sales) over (order by yr ) *100 ,2)
 as growth_pct from yearly_sales 
order by yr;

-- A7. Running total of sales by month
with monthly_sales as(select year(`Order Date`) as yr , month(`Order Date`) as mnth , round(sum(Sales),2) as total_sales 
from sales group by yr , mnth)
select yr , mnth , total_sales , round(sum(total_sales) over (order by yr,mnth) ,2) as running_total 
from monthly_sales order by yr , mnth;

-- A8. Customers whose total sales are above the average customer sales
select `Customer Name`, total_sales
from (
    select `Customer ID`, `Customer Name`, round(sum(Sales), 2) as total_sales
    from sales
    group by `Customer ID`, `Customer Name`
) cs
where total_sales > (
    select avg(t.total_sales)
    from (
        select sum(Sales) as total_sales
        from sales
        group by `Customer ID`
    ) t
)
order by total_sales desc;

-- A9. Repeat vs one-time customers
select customer_type,
       count(*) as customers,
       round(count(*) / sum(count(*)) over () * 100, 2) as pct_of_customers
from (
    select `Customer ID`,
           case when count(distinct `Order ID`) = 1 then 'One-time' else 'Repeat' end as customer_type
    from sales
    group by `Customer ID`
) t
group by customer_type;


-- A10. Discount buckets vs profit
with discount_buckets as (select Sales , Profit , 
case when Discount = 0 then '1.No Discount'
when Discount <= 0.2 then '2.upto 20%'
 when Discount <=0.4 then '3. 21% to 40%'
 else '4.above 40%'  end as discount_bucket from sales )
 select discount_bucket,
       count(*)                               as order_lines,
       round(avg(Profit), 2)                  as avg_profit,
       round(sum(Profit), 2)                  as total_profit,
       round(sum(Profit) / sum(Sales) * 100, 2) as profit_margin_pct
from discount_buckets
group by discount_bucket
order by discount_bucket;
