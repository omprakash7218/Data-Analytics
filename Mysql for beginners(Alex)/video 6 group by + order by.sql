SELECT * from parks_and_recreation.employee_demographics;

SELECT distinct gender from parks_and_recreation.employee_demographics;

select salary , max(salary)
from parks_and_recreation.employee_salary
group by salary
;

select gender  , avg(age)
from parks_and_recreation.employee_demographics
group by gender 
;

select first_name  , avg(age) , min(age) + 12
from parks_and_recreation.employee_demographics
group by first_name
;

select gender  , min(age) , max(age) , avg(age) , count(employee_id)
from parks_and_recreation.employee_demographics 
group by gender
;


select *from employee_demographics
order by gender, age desc;

select *from employee_demographics
order by 5 , 4 ;
