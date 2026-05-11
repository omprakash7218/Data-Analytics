-- case statement in mysql
-- case statement also makes a new column

select first_name , last_name ,
	case 
		when age <= 30 then 'YOUNG'
		when age between 31 and 50 then 'OLD'
        when age >= 50 then 'On death door '
    end as Age_bracket
    
from parks_and_recreation.employee_demographics;



-- Pay Increase and Bonuses
-- salary < 50000 increase 5%
-- salary >50000 increase 8%
-- if occupation = finance then bonus 10%
Select 
	first_name, last_name, salary,
		case
        when salary < 50000 then salary*1.05
        when salary > 50000 then salary*1.08
        
        end as New_salary ,
        
        case 
        when dept_id = 6 then salary*0.10
        end as Bonus
	from parks_and_recreation.employee_salary;
    
    select * from parks_and_recreation.parks_departments;
    select * from parks_and_recreation.employee_salary;