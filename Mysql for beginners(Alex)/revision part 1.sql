select *
from  parks_and_recreation.employee_salary;



select *
from  parks_and_recreation.employee_demographics;

select first_name , gender, age , age + 10, (age + 50 )*12    #PEMDAS
from  parks_and_recreation.employee_demographics;

select first_name , age 
from parks_and_recreation.employee_demographics
where (first_name = "Tom" and age = 36) or age > 36;

select * 
from parks_and_recreation.employee_salary
where first_name like "Le%";

select * 
from parks_and_recreation.employee_salary
where  employee_id = 1 ;


select distinct dept_id from parks_and_recreation.employee_salary;

select distinct gender from parks_and_recreation.employee_demographics;

select distinct first_name , gender from parks_and_recreation.employee_demographics;



select * from parks_and_recreation.employee_demographics
where birth_date > "1977-01-01" and first_name like  "%n";

select * from parks_and_recreation.employee_demographics
where (birth_date > "1977-01-01" and gender ="Female") or age >60;

select * from parks_and_recreation.employee_demographics
where (birth_date like "197%" and gender ="Female") or age >60;