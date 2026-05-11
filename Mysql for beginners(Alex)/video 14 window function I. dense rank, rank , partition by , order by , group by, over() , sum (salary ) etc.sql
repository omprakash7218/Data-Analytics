-- window functions

select dem.first_name , dem.last_name ,gender , salary , avg(salary) over(partition by gender )
 from employee_demographics as dem 
join employee_salary as sal
on dem.employee_id = sal.employee_id
group by dem.first_name , dem.last_name ,gender , salary ;


select gender , avg(salary) as average_salary
	from parks_and_recreation.employee_salary as sal
		join employee_demographics as dem
			on dem.employee_id = sal.employee_id
            group by gender;
            
            
select dem.first_name, dem.last_name , salary,  avg(salary) over(partition by gender)
	from parks_and_recreation.employee_salary as sal
		join employee_demographics as dem
			on dem.employee_id = sal.employee_id;
            
            
            
select dem.first_name, dem.last_name , salary,  sum(salary) over(partition by gender) as total
	from parks_and_recreation.employee_salary as sal
		join employee_demographics as dem
			on dem.employee_id = sal.employee_id;
            
            
            
select dem.first_name, 
	dem.last_name , 
	salary,  
	sum(salary) over(partition by gender order by dem.employee_id) as rolling_total
	from parks_and_recreation.employee_salary as sal
		join employee_demographics as dem
			on dem.employee_id = sal.employee_id;

select dem.first_name, 
	dem.last_name , 
	salary,  
    gender,
	row_number() over(partition by gender order by salary desc) as row_numbers,
    rank() over (partition by gender order by salary desc) as rank_num,
	dense_rank() over (partition by gender order by salary desc) as dense_rank_num
	from parks_and_recreation.employee_salary as sal
		join employee_demographics as dem
			on dem.employee_id = sal.employee_id;
            

select * from employee_salary;