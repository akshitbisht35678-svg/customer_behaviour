-- 	Q1 what is the total_Revenue genrated by male vs female customers
select  gender,
sum(purchase_amount) as total_revenue 
from customer
group by gender;
--Q2 which customer used a discount but still spent more than average purchase amount 
select customer_id,purchase_amount
from customer 
where discount_applied = 'Yes' and purchase_amount>=(select avg(purchase_amount) from customer);
--Q3 which are the top 5 products with the highest average review rating ?
select item_purchased,
avg(review_rating) as highest_avg_review_rating
from customer
group by item_purchased
order by highest_avg_review_rating desc limit 5 ;
--Q4 compare the average purchase amounts between standard and express shipping 
select shipping_type,
avg(purchase_amount)
from customer
where shipping_type in ('Standard','Express')
group by shipping_type;
--Q5 Do subscriber customers spend more ? compare avg spend and total revenue
select subscription_status,
count(customer_id) as total_customer,
avg(purchase_amount) as avg_amount,
sum(purchase_amount) as total_amount
group by subscription_status
order by total_revenue,avg_amount desc;
--  Q6 	Which 5 products have the highest percentage with discount applied ? 
select item_purchased ,
round(100*sum(case when discount_applied = 'Yes' then 1 else 0 end)/count(*),2) as discount_rate
from customer
group by item_purchased
order by discount_rate desc 
limit 5 ;
select * from customer;
--Q7	segment customers into new , returning , and loyal based on their total number of previous purchases , show the count of each segment .
with customer_type as (
select customer_id , previous_purchases,
case 
when previous_purchases = 1 then 'new'
when previous_purchases between 2 and 10 then 'returning'
else 'loyal'
end as customer_segment
from customer)
select customer_segment,count(*) as "number of customers"
from customer_type
group by customer_segment;	
-- Q8 what are the top 3 purchased products within each category
with item_counts as (
select category,
item_purchased,
count(customer_id) as total_orders,
row_number() over(partition by category order by count(customer_id) desc ) as item_rank
from customer 
group by category,item_purchased)
select item_rank,category,item_purchased,total_orders
from item _counts
where item_rank <= 3;
)
 -- Q9 ARE CUSTOMERS WHO ARE REPEAT BUYERS (more than 5 previous purchases ) also likely to subscribe?
 select subscription_status,
 count(customer_id) as repeat_buyers
 from customer
 where previous_purchases > 5
 group by subscription_status;
 -- Q10 what is the revenue contricbution of each age group?
 select age_group,
 sum(purchase_amount) as total_revenue
from customer 
group by age_group
order by total_revenue desc ;
			

