-- strings (There are various strings in mysql some of which , we are going to discuss here

select * from parks_and_recreation.employee_salary
where salary > 60000;

-- 1.length string 
select first_name,length(first_name)
from parks_and_recreation.employee_demographics
order by first_name;

-- 2.upper string 
select first_name , upper(first_name)
from parks_and_recreation.employee_demographics;

-- 3. lower string
select first_name , 
upper(first_name), 
last_name , 
lower(last_name),
length(first_name) as firstnamecount,
length(last_name) as lastnamecount
	from employee_demographics;


-- trim 




-- left , right 
select first_name, left(first_name, 2), right(first_name , 2)                                                                                                                                                                                                                                                                                                                      
from employee_demographics;

-- substring 
select first_name,
	substring(first_name,2,3)
	from employee_demographics;
    
select birth_date, substring(birth_date, 6,2) as birth_month
	from employee_demographics;

-- replace 
select first_name, replace(first_name,'a','z')
	from employee_demographics;
    
-- locate
select locate('a' , 'Omprakash Chaudhary');

-- locate 
select first_name , locate('nn', first_name) as location_of_nn
	from employee_demographics;
    
-- concat
select first_name , last_name,
	concat(first_name,' ' ,last_name)
	from employee_salary;

