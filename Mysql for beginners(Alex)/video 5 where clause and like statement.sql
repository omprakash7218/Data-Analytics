-- where clause 
select * from parks_and_recreation.employee_salary
where first_name = "Leslie" and dept_id = 1;


select * from parks_and_recreation.employee_demographics 
where (first_name ='Leslie' and age =44 )or age >55;


--- LIKE Statement 
-- % and _
select * from parks_and_recreation.employee_demographics 
# where first_name = 'Jerry';
# where first_name like 'a__';
#where first_name like 'a_%';
where birth_date like "1989%";