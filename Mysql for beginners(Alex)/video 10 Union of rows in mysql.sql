-- Unions 
-- it is used combine rows in mysql on the other hand join was used to merge two columns 
select * from employee_demographics;
select * from employee_salary;

Select first_name , last_name 
	 From employee_demographics 
		union all
select first_name , last_name
	From parks_and_recreation.employee_salary;
    
    
-- unions 

select first_name, last_name, 'Old Male' as Label
	from parks_and_recreation.employee_demographics
    where age > 40 and gender = 'Male'
    
		union distinct 
select first_name, last_name, 'Old Female'
	from parks_and_recreation.employee_demographics
    where age > 40 and gender = 'Female'
		union distinct 
select first_name, last_name, 'Highly paid employee' as Label 
	from parks_and_recreation.employee_salary
    where salary > 70000
    order by first_name, last_name;
    
    
-- checking my understanding using my  own analysis 
 
 select * from employee_demographics;
 select * from employee_salary;
 select * from parks_departments;
 
 select employee_id, first_name, last_name , "Experienced employee" as Label
	from parks_and_recreation.employee_demographics 
		where age >40 
		union 
select employee_id, first_name, last_name, 'Valuable employee' as Label
	from parks_and_recreation.employee_salary
		where salary >= 60000
        order by first_name, last_name;
    