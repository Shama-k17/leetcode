# Write your MySQL query statement below
With NewTable as(
    select id,num,
    Lead(num,1) over() as first,
    lag(num,1) over() as second
    from Logs
)

select Distinct(num) as ConsecutiveNums
from NewTable
where num=first and first=second;