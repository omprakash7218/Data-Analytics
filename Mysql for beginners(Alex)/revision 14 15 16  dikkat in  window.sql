select avg(avg_sal) from (select avg(salary) avg_sal from employee_salary sal
	join employee_demographics dem
    on dem.employee_id = sal.employee_id
		group by gender ) avgsal;
        
        
-- now i want to make this same table using CTE 

with combined_demsal as (select dem.first_name as firstname, dem.last_name , salary , birth_date
from employee_demographics dem 
	join employee_salary sal
		on dem.employee_id = sal.employee_id
        )
        select firstname , salary from combined_demsal 
        ;
        
with combineddemsal2 as 
(
	select min(salary) minsal ,
		avg(salary) avg_sal ,
		max(salary) maxsal
		from employee_demographics dem
		join employee_salary sal
			on dem.employee_id = sal.employee_id
            group by gender 
)select avg(avg_sal) from combineddemsal2;



-- what if we want to add two CTE together \

with ex1 as 
(select * from employee_demographics 
	where birth_date >= '1980-01-01'
)
,
ex2 as (
SELECT * from employee_salary
where salary >= 50000
)
select *
from ex1 join ex2 on 
ex1.employee_id = ex2.employee_id;



-- revision for window function key words - 1. over (partition by ) 2. row_number , rank , dense_rank


select dem.first_name, sal.last_name, salary,sum(salary) over(partition by gender  order by dem.employee_id) rolling_total
from employee_demographics dem
	join employee_salary sal 
    on dem.employee_id = sal.employee_id
    ;
    
    
select dem.first_name, dem.last_name, birth_date,gender , salary,
row_number() over (partition by gender order by salary) rownum,
rank() over (partition by gender order by salary) rank_employee,
dense_rank() over (partition by gender order by salary) denserank

from employee_demographics dem
join employee_salary sal
on  sal.employee_id =dem.employee_id;

-- temporary table in mysql can be used in two different ways 1. if we want to make a table out of another existing table 2. make a new table by yourself in the page here 
    
create temporary table salary_over50k1 
(select * from employee_salary
where salary >= 50000
);
select * from salary_over50k1;

create temporary table favmovie
(first_name varchar(50),
last_name varchar(50),
favorite_movie varchar (50)
);
insert into favmovie
values ('Omprakash' , 'Chaudhary' , 'Bal Hanuman');
select * from favmovie;