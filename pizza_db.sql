create database pizza_db;

use pizza_db;


select sum(total_price) as Total_Revenue
from pizza_sales;

select *
from pizza_sales;

select sum(total_price) / count(distinct order_id) as Avg_Order_Value
from pizza_sales;

select sum(quantity) as Total_pizza_sold
from pizza_sales;

select count(distinct order_id) as total_orders
from pizza_sales;

select cast(cast(sum(quantity) as decimal(10, 2)) / 
cast(count(distinct order_id) as decimal(10, 2)) as decimal(10, 2)) as Avg_pizza_order
from pizza_sales;

describe pizza_sales;

SELECT 
  DAYNAME(STR_TO_DATE(order_date, '%d-%m-%Y')) AS order_day,
  COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DAYNAME(STR_TO_DATE(order_date, '%d-%m-%Y'));

select monthname(str_to_date(order_date, '%d-%m-%Y')) as Month_Name, count(distinct order_id) as Total_Orders
from pizza_sales
group by monthname(str_to_date(order_date, '%d-%m-%Y'))
order by Total_Orders desc;

select
	pizza_category,
    sum(total_price) as Total_sales,
    sum(total_price) * 100 / (select sum(total_price) from pizza_sales) as Total_sales
from pizza_sales
group by pizza_category;

SELECT
    pizza_size,
    CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_sales,
    CAST(
        SUM(total_price) * 100 / (
            SELECT SUM(total_price)
            FROM pizza_sales
            WHERE QUARTER(STR_TO_DATE(order_date, '%d-%m-%Y')) = 1
        ) AS DECIMAL(10,2)
    ) AS pct_sales
FROM pizza_sales
WHERE QUARTER(STR_TO_DATE(order_date, '%d-%m-%Y')) = 1
GROUP BY pizza_size
ORDER BY pct_sales DESC;

select pizza_name, sum(total_price) as Total_Revenue
from pizza_sales
group by pizza_name
order by total_revenue asc
limit 5; 

select pizza_name, sum(quantity) as Total_Quantity
from pizza_sales
group by pizza_name
order by Total_Quantity asc
limit 5; 

select pizza_name, count(distinct order_id) as Total_Orders
from pizza_sales
group by pizza_name
order by Total_Orders asc
limit 5;