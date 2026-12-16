-- 1581. Customer Who Visited but Did Not Make Any Transactions
/* Write your T-SQL query statement below */
select  customer_id,count(customer_id) as count_no_trans  from Visits 
where visit_id not in (
    select distinct visit_id from Transactions
)
group by customer_id;