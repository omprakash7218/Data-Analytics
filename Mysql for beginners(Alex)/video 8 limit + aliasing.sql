-- Limit & Aliasing

Select*  from parks_and_recreation.employee_demographics
order by age desc
limit 6
;

Select*  from parks_and_recreation.employee_demographics
order by age desc
limit 2,5;


-- Aliasing

select gender , avg(age) AS avg_age 
 from parks_and_recreation.employee_demographics

group by gender
having  avg_age >40
;
