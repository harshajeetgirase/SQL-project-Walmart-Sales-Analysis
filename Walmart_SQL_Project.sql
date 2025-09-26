use proj;

-- Walmart Business Problems
-- 1. Analyze Payment Methods and Sales
-- What are the different payment methods, and how many transactions and
-- items were sold with each method?

select 
	payment_method,
    count(quantity) as items_sold,
    round(sum(total),2) as Total_transcation
from walmart
group by 1;



-- 2. Identify the Highest-Rated Category in Each Branch
-- ● Question: Which category received the highest average rating in each branch?

select 
	branch,
    category,
	avg(rating) as avg_rating,
    rank() over(partition by branch order by avg(rating) desc ) as ranks 
from walmart
group by 1,2
order by 1,3 desc;


-- 3. Determine the Busiest Day for Each Branch
-- ● Question: What is the busiest day of the week for each branch based on transaction
-- volume?

select 
	date,
    dayofmonth(date)
from walmart;


-- 4. Calculate Total Quantity Sold by Payment Method
-- ● Question: How many items were sold through each payment method?

select 
	payment_method,
    count(quantity) as total_quantity
from walmart
group by 1;


-- 5. Analyze Category Ratings by City
-- ● Question: What are the average, minimum, and maximum ratings for each category in
-- each city?

select 
	city,
    category,
    avg(rating) as Average_rating,
    min(rating) as Minumum_rating,
    max(rating) as Maximum_rating
from walmart
group by 1,2
order by city ;


-- 6. Calculate Total Profit by Category
-- ● Question: What is the total profit for each category, ranked from highest to lowest?


select 
	category, 
	sum(total) as total_revenue,
    sum(total*profit_margin) as profit
from walmart
group by 1;


-- 7. Determine the Most Common Payment Method per Branch
-- ● Question: What is the most frequently used payment method in each branch?

with ctc
as
(
	select 
		branch,
		payment_method,
		count(*) as total_trans,
		rank() over(partition by branch order by count(*) desc) as ranked
	from walmart
	group by 1,2
	order by branch asc ,total_trans desc

)

select * 
from ctc
where ranked = 1;


-- 8. Analyze Sales Shifts Throughout the Day
-- ● Question: How many transactions occur in each shift (Morning, Afternoon, Evening)
-- across branches?

select 
	branch,
	case when extract(hour from time) < 12 then 'Morning'
		 when extract(hour from time) between 12 and 17  then 'Afternoon'
         else 'Evening'
	end as shift,
    count(*) as total_transcations
    
from walmart
group by 1,2
order by 1,3;

-- 9. Identify Branches with Highest Revenue Decline Year-Over-Year
-- ● Question: Which branches experienced the largest decrease in revenue compared to
-- the previous year?

select 
	date,
    (date,'%d-%m-%y') as formated_Dated
from walmart;
    




