create database mobile_sales_analysis;
use mobile_sales_analysis;

create table mobile_sales (
transaction_id int primary key,
brand varchar(50),
units_sold int,
price_per_unit decimal(10,2),
customer_age int,
city varchar(100),
payment_method varchar(50),
customer_ratings int,
mobile_model varchar(100),
date Date,
actual_dayname varchar(30),
total_sales decimal(12,2),
years_months varchar(20),
age_category varchar(20)
);

describe mobile_sales;
      
select * from mobile_sales;

select count(distinct transaction_id) from mobile_sales;


select distinct brand from mobile_sales;

select distinct city from mobile_sales;

-- -----------------------------------------------------
-- PHASE 1. Overall Sales Performance
-- -----------------------------------------------------
-- Q1. What is the total revenue generated from mobile sales?

select sum(total_sales) as revenue from mobile_sales;

-- Q2. How many units of mobile phones were sold?

select sum(units_sold) as total_unit_sold from mobile_sales;

-- Q3. How many total transactions were recorded?

select count(*) as total_transactions from mobile_sales;

-- Q4. What is the average revenue per transaction?

select round(avg(total_sales),2) as avg_revenue from mobile_sales;



-- -----------------------------------------------------
-- PHASE 2: BRAND PERFORMANCE ANALYSIS
-- -----------------------------------------------------

-- Q5. How much revenue does each mobile brand generate?
select brand,sum(total_sales) as brand_revenue from mobile_sales group by brand
order by brand_revenue desc;

-- Q6. How many units has each mobile brand sold?

select brand,sum(units_sold) total_units from mobile_sales group by brand
order by total_units desc;

-- Q7. How many transactions does each mobile brand have?

select brand,count(*) as total_transactions from mobile_sales group by brand
 order by total_transactions desc;

-- Q8. Which mobile brand generates the highest revenue?

select brand,sum(total_sales) as total_revenue from mobile_sales group by brand
order by total_revenue desc limit 1;



-- -----------------------------------------------------
-- PHASE 3: MOBILE MODEL PERFORMANCE
-- -----------------------------------------------------

-- Q9. How much revenue does each mobile model generate?
select mobile_model,sum(total_sales) revenue from mobile_sales
 group by mobile_model order by revenue desc;
 
-- Q10. Which mobile models have sold the most units?
select mobile_model,sum(units_sold) total_units from mobile_sales
group by mobile_model order by total_units desc;

-- Q11. What is the average selling price of each mobile model?

select mobile_model, round(avg(price_per_unit),2) as avg_price from mobile_sales
group by mobile_model order by avg_price desc;

-- Q12. Which are the top 10 mobile models by revenue?

select mobile_model,sum(total_sales) as total from mobile_sales
group by mobile_model order by total desc limit 10;

select * from mobile_sales;

      
-- -----------------------------------------------------
-- PHASE 4: CITY PERFORMANCE
-- -----------------------------------------------------

-- Q13. How much revenue does each city generate?
select city,sum(total_sales) as revenue from mobile_sales
group by city order by revenue desc;

-- Q14. How many mobile units are sold in each city?
select city,sum(units_sold) as total_sold from mobile_sales
group by city order by total_sold  desc;

-- Q15. How many transactions are recorded in each city?
select city,count(*) as transactions from mobile_sales
group by city order by transactions  desc;
-- Q16. Which are the top 10 cities by revenue?
select city,sum(total_sales) as top_revenue from mobile_sales
group by city order by top_revenue desc limit 10;

-- -----------------------------------------------------
-- PHASE 5: MONTHLY SALES TRENDS
-- -----------------------------------------------------

-- Q17. How much revenue is generated each month?
select years_months,sum(total_sales) as revenue from mobile_sales
group by years_months order by years_months asc;

-- Q18. How many units are sold each month?
select years_months,sum(units_sold) as total from mobile_sales
group by years_months order by years_months asc;
-- Q19. How many transactions occur each month?
select years_months,count(*) as transactions from mobile_sales
group by years_months order by years_months asc;
-- Q20. Which month generates the highest revenue?
select years_months,sum(total_sales) as high_revenue from mobile_sales
group by years_months order by high_revenue desc limit 1;

-- -----------------------------------------------------
-- PHASE 6: CUSTOMER INSIGHTS
-- -----------------------------------------------------

-- Q21. How much revenue does each customer age group generate?
select age_category,sum(total_sales) as revenue from mobile_sales
group by age_category;
-- Q22. How many mobile units are purchased by each customer age group?

select age_category,sum(units_sold) as total from mobile_sales
group by age_category;

-- Q23. How many transactions are recorded for each customer age group?
select age_category,count(*) as transactions from mobile_sales
group by age_category;
-- Q24. What is the average customer rating for each age group?
select age_category,avg(customer_ratings) as avg_ratings from mobile_sales
group by age_category;


-- -----------------------------------------------------
-- PHASE 7: PAYMENT ANALYSIS
-- -----------------------------------------------------

-- Q25. How much revenue is generated by each payment method?
select payment_method,sum(total_sales) as revenue from mobile_sales
group by payment_method;

-- Q26. How many transactions occur through each payment method?
select payment_method,count(*) as transactions from mobile_sales
group by payment_method;
-- Q27. How many mobile units are sold through each payment method?
select payment_method,sum(units_sold) as total_units_sold  from mobile_sales
group by payment_method;

-- -----------------------------------------------------
-- PHASE 8: DAY-WISE SALES ANALYSIS
-- -----------------------------------------------------

-- Q28. How much revenue is generated on each day of the week?
select actual_dayname,sum(total_sales) as revenue from mobile_sales
group by actual_dayname;

-- Q29. How many mobile units are sold on each day of the week?
select actual_dayname,sum(units_sold) as total_units_sold from mobile_sales
group by actual_dayname;

-- Q30. Which day of the week generates the highest revenue?

select actual_dayname,sum(total_sales) as revenue from mobile_sales
group by actual_dayname order by revenue desc limit 1;



 
-- -----------------------------------------------------
-- 	ADVANCED ANALYSIS
-- -----------------------------------------------------
-- Q31	What are the top 3 revenue-generating mobile models within each brand?

with ranks_model as(
select brand,mobile_model,sum(total_sales) as revenue,
row_number() over(partition by brand order by sum(total_sales) desc) as top_rank
from mobile_sales group by brand,mobile_model
)
select * from ranks_model where top_rank <=3 order by brand,top_rank;


-- Q32 What are the top 3 revenue-generating cities within each brand?

with top_city as (
select brand,city,sum(total_sales) as top_cities_revenue,
dense_rank() over(partition by brand order by sum(total_sales)desc) as top_cities
 from mobile_sales group by brand,city
)
select * from top_city where top_cities <=3 order by brand, top_cities;

-- Q33	Which mobile models generate more revenue than the average model revenue?
with models_revenue as (
select mobile_model,sum(total_sales) as total_revenue from mobile_sales
group by mobile_model
)
select * from models_revenue where total_revenue > (
select round(avg(total_revenue),2) from models_revenue ) order by total_revenue desc;


-- Q34. How much did monthly revenue increase or decrease compared to the previous month?

with monthly_sale as(
select years_months,sum(total_sales) as revenue from mobile_sales group by years_months
)
select years_months,
   revenue,lag(revenue) over (order by years_months) as previous_month_revenue,
   revenue - lag(revenue) over (order by years_months) as revenue_difference from monthly_sale
   order by years_months;














 
 
 























 
 
 
 




