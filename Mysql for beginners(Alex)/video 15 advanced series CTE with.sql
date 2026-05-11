-- Advance mysql
-- CTE - common table expression

with CTE_example as
(
select gender as Gender , avg(salary) avgsal, min(salary) minsal, max(salary) maxsal, count(salary) cntsal
from employee_demographics dem
join employee_salary sal
 on dem.employee_id = sal.employee_id
 group by gender
 )
 select avg(avgsal)
 from CTE_example
 ;
 
 -- use subquery to make the above table 
 


 
 
 with ex1 as
 ( select employee_id , gender , first_name , birth_date
	from employee_demographics
		where birth_date > '1900-01-01'
 ),
	ex2 as
(
select employee_id , salary , first_name
	from employee_salary
		where salary> 20000
)
select * 
from ex1 join ex2 
on ex1.employee_id = ex2.employee_id;

 