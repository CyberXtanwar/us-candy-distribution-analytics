create database candy_distribution;

use candy_distribution;
select * from candy_sales
limit 10;

alter table candy_sales
modify column `Order date` date ,
modify column `Ship date` date ;

ALTER TABLE candy_sales
RENAME COLUMN `Order Date` TO order_date,
RENAME COLUMN `Ship Date` TO ship_date,
RENAME COLUMN `Order ID` TO order_id,
RENAME COLUMN `Customer ID` TO customer_id,
RENAME COLUMN `Product ID` TO product_id,
RENAME COLUMN `Product Name` TO product_name,
RENAME COLUMN `Gross Profit` TO gross_profit,
RENAME COLUMN `Country/Region` TO country_region,
RENAME COLUMN `State/Province` TO state_province,
RENAME COLUMN `Ship Mode` TO ship_mode;

-- KPI
select round(sum(sales) ,2)as total_revenue,
round(sum(gross_profit),2) as gross_profit,
sum(units) as units_sold, 
count(distinct order_id) as total_orders , 
count(distinct customer_id ) as total_customers,
round(sum(sales)/count(distinct order_id),2) as aov,
round((sum(gross_profit) / sum(sales))*100,2) as profit_margin
from candy_sales ;


-- time analysis
 
select Year(order_date) as years , 
round(sum(sales),3) as total_revenue
from candy_sales
group by years
order by years ;

select Year(order_date) as years , 
round(sum(sales),3) as total_revenue
from candy_sales
group by years
order by total_revenue desc
limit 1 ;

select date_format(order_date, '%Y-%m')  as month_year , 
round(sum(sales),2)
from candy_sales
group by month_year
order by month_year;

select date_format(order_date, '%Y-%m')  as month_year , 
round(sum(sales),2) as total_revenue
from candy_sales
group by month_year
order by total_revenue desc
limit 1 ;

select year(order_date)as years,
round(sum(gross_profit),2) as gross_profit
from candy_sales
group by years
order by years;

with yearly_sales as (
    select
        year(order_date) as sales_year,
        round(sum(sales), 2) as total_revenue
    from candy_sales
    group by sales_year
)
select
    sales_year,
    ROUND(
        (
            (total_revenue - lag(total_revenue) over (order by sales_year))
            / lag(total_revenue) over (order by sales_year)
        ) * 100,
        2
    ) as sales_growth
from yearly_sales
order  by sales_year;


with yearly_profit as (
select 
year(order_date) as profit_year,
round(sum(gross_profit) ,2) as gross_profit
from candy_sales
group by profit_year
order by profit_year)
select 
profit_year,
round(
(
(gross_profit- lag(gross_profit) over(order by profit_year)) 
/lag(gross_profit) over(order by profit_year) )*100 ,2
) as profit_growth
from yearly_profit
order by profit_year;

--  product analysis

select product_name , sum(units) as unit_sold, 
round(sum(sales),2) as revenue,
round(sum(gross_profit),2) as gross_profit, 
round(
(sum(gross_profit) / sum(sales)) *100 ,2
) as profit_margin
from candy_sales
group by product_name
order by unit_sold desc;


--  division analysis

select 
division ,
sum(units) as unit_sold,
round(sum(sales),2) as revenue,
round(sum(gross_profit), 2) as profit, 
round(
(sum(gross_profit) /sum(sales) ) *100 ,2
) as profit_margin,
 round(
        sum(sales) / sum(sum(sales)) over() * 100,
        2) as revenue_percentage
from candy_sales
group by division
order by unit_sold desc;


--   geographical analysis 

-- country-  
select  country_region as country,
sum(units) as unit_sold,
round(sum(sales),2) as revenue,
round(sum(gross_profit), 2) as profit
from candy_sales
group by country
order by revenue desc;


-- region  -- 
select region , round(sum(sales),2) as revenue,
round(sum(gross_profit), 2) as profit,
round(
(sum(sales) / sum(sum(sales)) over() ) *100 ,2)as revenue_percentage,
round
((sum(gross_profit) / sum(sales) )*100,2) as profit_margin
from candy_sales
group by region 
order by revenue desc;

-- state -- 

select state_province as states, 
round(sum(sales),2) as revenue
from candy_sales
group by states
order by revenue desc
limit 1;

select state_province as states, 
round(sum(sales),2) as revenue
from candy_sales
group by states
order by revenue 
limit 1;

-- city --
select city, 
round(
(sum(sales) / sum(sum(sales)) over() ) *100 ,2)as revenue_percentage
from candy_sales
group by city
order by revenue_percentage desc
limit 15;

select
count(*) as total_orders,
sum(ship_date < order_date) as invalid_dates,
sum(ship_date = order_date) as same_day_shipping,
min(datediff(ship_date, order_date)) as min_delivery_days,
max(datediff(ship_date, order_date)) as max_delivery_days
from candy_sales;

 -- shiping analysis -- 
select  ship_mode,
count(*) as total_orders,
round(avg(`Shipping Days`), 2) as avg_shipping_days,
min(`Shipping Days`) as min_shipping_days,
max(`Shipping Days`) as max_shipping_days
from candy_sales
group by ship_mode;


select
region,
count(distinct order_id) as total_orders,
round(avg(datediff(ship_date, order_date)), 2) as avg_shipping_days
from candy_sales
group by region
order by avg_shipping_days;

-- Customer analysis ---

select customer_id,
round(sum(sales), 2) as revenue,
round(sum(gross_profit), 2) as profit,
count(distinct order_id) as total_orders
from candy_sales
group by customer_id
order by revenue desc
limit 10; 