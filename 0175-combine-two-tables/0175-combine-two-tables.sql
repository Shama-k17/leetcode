# Write your MySQL query statement below
select P.firstName,P.lastName,A.city,A.state from Address A
Right Join Person P
on P.personId=A.personID