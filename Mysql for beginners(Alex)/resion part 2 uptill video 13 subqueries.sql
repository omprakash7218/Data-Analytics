-- Revision for vid string , case statement, subqueries

-- string 

select first_name, length(first_name), upper(first_name), lower(first_name)
from employee_demographics;

--  trim

select first_name, left(first_name, 2), right(first_name, 2)
from employee_demographics;

-- substring 

select first_name, birth_date, substring(birth_date , 6,2)  birth_month
from employee_demographics;

-- replace 

select first_name , last_name , replace(first_name , 'a' , 'z') first_name_a_z , replace(last_name , 'a' , 'k') last_name_a_k
from employee_demographics;


select locate('a' , 'omprakash');

select concat(first_name, ' ' , last_name) from employee_demographics;

-- case statement 

select first_name , last_name , birth_date,
case 
	when age <= 30 then "young"
    when age between 30 and 50  then 'mid age '
    when age > 5 then 'old'

end as age_bracket
 from employee_demographics
;

select * from parks_departments;


select * ,
	case 
		when salary <= 50000 then salary*1.05
        when salary > 50000 then salary*1.1
    end as New_salary,
	case 
    when dept_id = 6 then salary*.15
    end as Bonus
from employee_salary;


-- subqueries in where 

select * from employee_demographics;
select * from employee_salary;

select * from employee_demographics
	where employee_id in (select employee_id from employee_salary where dept_id = 1);
    
select * from employee_salary
where employee_id in (
select employee_id from employee_demographics where birth_date >= '1980-01-01'
);


-- subqueries in select statement 
-- it is used as a comparison row only 1 row can be used in this subquery

select *, (select MIN(salary) from employee_salary) from employee_salary;


select *,
(select MIN(salary) from employee_salary) min_salary,
(select max(salary) from employee_salary) max_salary,
(select avg(salary) from employee_salary) avg_slalary from employee_salary;

-- subqueries in from 
-- i think, it is a bit tough

select avg(age), gender, min(age), max(age) 
from employee_demographics
	group by gender;

select * 
from employee_demographics
	order by age desc;

-- what if someone needs an average age of female and male combined

select avg(age)
from employee_demographics; -- it gives the average age of all the empoyee in the firm


select avg(avg_age) from (select avg(age) avg_age
from employee_demographics
group by gender) avg_table;


-- we can get avg salary of different department , or avg salary for all people in a table
select avg(salary), dept_id from employee_salary group by dept_id;

-- but to get avg of all department we will have to use subquery in from statement 

select avg(avg_sal) from 
(select avg(salary) avg_sal from employee_salary group by dept_id)
avg_sal_asperdepartment ;