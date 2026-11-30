-- 586. Customer Placing the Largest Number of Orders

/* Write your T-SQL query statement below */
select top 1 customer_number from Orders 
group by customer_number 
order by  count(*) desc;