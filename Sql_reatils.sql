--sql retail sales analysis--
Create table retail_sales(
transactions_id	INT Primary key,
sale_date Date,
sale_time time,
customer_id	INT,
gender	VARCHAR(15),
age	INT,
category VARCHAR(15),	
quantiy	INT,
price_per_unit	FLOAT,
cogs FLOAT,	
total_sale FLOAT
);

select * from retail_sales;

--Write a SQL query to retrieve all columns for sales made on '2022-11-05:

Select* from retail_sales
where 
sale_date='2022-11-05';

--Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:

Select* from retail_sales
group by 1
where 
category='clothing'
and 
to_char(sale_date,'YYYY-MM')='2022-11'
and 
quantiy>=4

--Write a SQL query to calculate the total sales (total_sale) for each category.:

select category,
sum(total_sale)as  total_sales
from retail_sales
group by 1


--Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:

select 
round(avg(age),2)
from retail_sales
where  
category='Beauty'


--Write a SQL query to find all transactions where the total_sale is greater than 1000.:


Select* from retail_sales
where 
total_sale >='1000'

---Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.:
Select category,
gender,
count(*) as trans_id
from retail_sales
group by category,gender
order by 1


--Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:

Select Year,
month,
avg_sale
From
  (Select
    Extract (Year from sale_date) as year,
    Extract (Month from sale_date) as month,
    avg(total_sale)as avg_sale, -- Note the comma added here
    Rank()over(partition by extract(Year from sale_date) order by avg(total_sale) Desc)as rank
  from retail_sales
  group by 1,2
  ) as t1
Where rank=1

--Write a SQL query to find the top 5 customers based on the highest total sales 

Select 
  customer_id,
    SUM(total_sale) as total_sales
from retail_sales
Group by 1
order by 2 desc
limit 5


--Write a SQL query to find the number of unique customers who purchased items from each category

Select
category,
count(distinct customer_id) as unique_cs
from retail_sales
Group by 1 


--Write a SQL query to create each shift and number of orders (Example: Morning <12, Afternoon Between 12 & 17, Evening >17):


With
hourly_sale as
(
Select *,
Case 
When extract (hour from sale_time)< 12 Then 'Morning'
When extract (hour from sale_time)Between 12 And 17 Then 'Afternoon'
Else 'Evening'
end as shift
from retail_sales
)

Select shift,
count(*)as total_orders
from hourly_sale
group by shift