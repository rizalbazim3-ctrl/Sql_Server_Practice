-- 184. Department Highest Salary

/* Write your T-SQL query statement below */
select d.name as Department, e.name as Employee,e.salary as Salary from Employee e
inner join Department d
on e.departmentId  = d.id
inner join(
    select departmentId,max(salary) as salary from Employee
    group by departmentId 
) as m
on m.departmentId  = e.departmentId  and m.salary = e.salary;
