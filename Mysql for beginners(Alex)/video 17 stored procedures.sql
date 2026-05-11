-- stored procedures
select *from employee_salary
where salary >= 50000;

create procedure large_salaries()
select *from employee_salary
where salary >= 50000;

call large_salaries();

-- DELIMITER these are sign or anything that we use to say to editor the code will end when i say it ends .
-- example is below 

delimiter $$
create procedure large_salaries2()
begin
select *from employee_salary
where salary >= 50000;
select *from employee_demographics
where birth_date>='1980-01-01';
end$$
delimiter ;




delimiter $$
create procedure large_salaries14(em int)
begin 
select * from employee_salary 
where em =employee_id
;
end $$
delimiter ;
call large_salaries14(1
);

create procedure old_employees2(employee_ids int) 
	select *
    from employee_demographics
    
	where employee_ids = employee_id;
    
    call old_employees2(3);