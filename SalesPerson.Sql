-- 607. Sales Person

/* Write your T-SQL query statement below */
select name from SalesPerson
where  sales_id not in (
select s.Sales_id from SalesPerson s
inner join Orders o
on s.sales_id = o.Sales_id
where  o.com_id =
 (select com_id from Company
where name = 'RED'))