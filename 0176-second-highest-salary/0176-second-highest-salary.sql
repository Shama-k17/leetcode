# Write your MySQL query statement below

With newTable as(
    select id,salary, dense_rank() over( order by salary Desc) as rnk
    from Employee
)

select Max(salary) as SecondHighestSalary
from newTable
where rnk=2;