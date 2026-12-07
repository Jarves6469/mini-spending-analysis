-- Load clean_spending.csv into the table
use spending_analysis;
select * from clean_spending;
-- Query 1: total by city 
select city, sum(amount) as total_spending from clean_spending
group by city
order by total_spending desc;

-- Query 2: average by category
select category, round(avg(amount),2) as avg_amount from clean_spending
group by category
order by avg_amount desc;
 
-- Query 3: monthly total 
select month, sum(amount) as total_spending from clean_spending
group by month 
order by month;

-- Query 4: top 5 transactions
select * from clean_spending
order by amount desc
limit 5;

-- Query 5: rank within each city
select city,amount, dense_rank() over(partition by city order by amount desc) as city_rank from clean_spending;
