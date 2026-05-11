-- inner  Joins 

select dem.employee_id, age , occupation , sal.employee_id
	from employee_demographics as dem
    inner join employee_salary as sal
	on dem.employee_id = sal.employee_id;

-- outer join

select dem.employee_id , dem.first_name , dem.last_name , occupation , salary , dept_id  
from employee_salary as sal
	left outer join employee_demographics as dem 
		on sal.employee_id = dem.employee_id; 


-- self join 

select sal1.employee_id ,sal1.first_name , sal1.last_name, sal2.employee_id , sal2.first_name as santa_firstname, sal2.last_name as santa_lastname  from employee_salary as sal1
	join employee_salary as sal2
    on sal1.employee_id + 1 = sal2.employee_id;
    
    
-- multiple table

select * from employee_demographics as dem
	join employee_salary as sal
		on sal.employee_id = dem.employee_id
	join parks_departments as pd  on sal.dept_id = pd.department_id;

select * from parks_departments;
