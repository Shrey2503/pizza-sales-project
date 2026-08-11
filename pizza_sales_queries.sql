select * from pizza_sales

select sum(total_price) as Total_Revenue from pizza_sales

select sum(total_price) / count(distinct order_id) as Avg_Order_Value from pizza_sales

select sum(quantity) as Total_Pizza_Sold from pizza_sales 

select count(distinct order_id) as Total_order from pizza_sales

select cast(sum(quantity) as decimal (10,2)) / cast(count(distinct order_id) as decimal (10,2)) as avg_pizza_per_order from pizza_sales

select datename(DW, order_date) as order_day, count(distinct order_id) as total_orders
from pizza_sales
group by datename(DW, order_date)

select datename(month, order_date) as month_name, count(distinct order_id) as total_orders
from pizza_sales
group by datename(MONTH, order_date)
order by total_orders desc

select pizza_category, sum(total_price) * 100 / (select sum(total_price) from pizza_sales)
as PCT from pizza_sales 
group by pizza_category

select pizza_category, sum(total_price) as total_sales, sum(total_price) * 100 / 
(select sum(total_price) from pizza_sales where month(order_date) = 1)
as PCT from pizza_sales 
where month(order_date) = 1
group by pizza_category

select pizza_size, cast(sum(total_price) as decimal(10,2)) as total_sales, cast( sum(total_price) * 100 / 
(select sum(total_price) from pizza_sales where DATEPART(quarter, order_date) =1) as decimal(10,2)) as PCT
from pizza_sales 
where DATEPART(quarter, order_date) =1
group by pizza_size
order by PCT

select top 5 pizza_name, count(distinct order_id ) as Total_Orders from pizza_sales
group by pizza_name
order by Total_Orders asc


