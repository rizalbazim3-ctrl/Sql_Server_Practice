-- 1378. Replace Employee ID With The Unique Identifier

/* Write your T-SQL query statement below */
select s.unique_id as unique_id , e.name from Employees e
left join EmployeeUNI s
on s.id = e.id;