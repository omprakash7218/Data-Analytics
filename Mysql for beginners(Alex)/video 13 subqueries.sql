-- subqueries in where clause 

select * from employee_demographics
	where employee_id in ( select employee_id from employee_salary
										where dept_id = 1 )
    ;


-- subquery in select statement 

select * , (select avg(salary) from employee_salary) 
from employee_salary; 

-- subqueries in from statement

select gender, avg(age), max(age), min(age), count(age) 
from employee_demographics
	group by gender ;

select avg(avgage) from (select gender, 
avg(age) as avgage , 
max(age) as maxage , 
min(age) asminage, 
count(age) as cntage 
from employee_demographics
	group by gender ) as avgtable;



select avg(salary) from employee_salary;


select  employee_id , first_name , last_name from employee_salary
		where dept_id = 1;