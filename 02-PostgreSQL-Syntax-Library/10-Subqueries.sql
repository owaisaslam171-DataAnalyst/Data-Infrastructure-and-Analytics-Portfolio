select * from employee_demographics;
select * from employee_salary;
select * from parks_departments;

--subqueries--
--we used when we show data on base of where statement, but that data on base of which we want to show something
--is not same table but in another table 
-- like we want to show full names from emp_ demo of only those employee whose department id is '1', but emp_demo
-- has no coumn depriority_table_id but table emp_sal has 
select * from employee_demographics where first_name = 'Tom';

select 
employee_id , concat(first_name,' ',last_name) as Emp_full_Name
from employee_demographics
where employee_id in (
					select employee_id
					from employee_salary
					where depriority_table_id = 1 
)
order by employee_id
;

select 
employee_id , concat(first_name,' ',last_name) as Emp_full_Name 
from employee_demographics
where employee_id in (
					select employee_id
					from employee_salary
					where depriority_table_id in(
						select department_id  from parks_departments where department_name = 'Parks and Recreation'
					) 
)
order by employee_id
;

select 
priority_table.first_name , 
priority_table.salary  , 
priority_table.average_sal , 
case 
		when priority_table.average_sal < priority_table.salary then 'less than average'
		when priority_table.average_sal > priority_table.salary then 'greater than average'
end as status
from 
(   --this inner query will execute first and we name this query out put as priority_table so we can use its output
select 
first_name , salary  , (select avg(salary) from employee_salary) as average_sal
from 
employee_salary
) as priority_table
--group by(first_name , salary)
;



SELECT 
    priority_table.first_name,
    priority_table.salary,
    priority_table.global_avg,
    -- The outer query now views the average as a fixed column, so this works!
    CASE 
        WHEN priority_table.salary > priority_table.global_avg THEN 'greater than average'
        WHEN priority_table.salary < priority_table.global_avg THEN 'less than average'
        ELSE 'exactly average'
    END AS status
FROM (
    -- INNER LOOP: This executes FIRST and locks the values into memory
    SELECT 
        first_name, 
        salary, 
        (SELECT AVG(salary) FROM employee_salary) AS global_avg
    FROM employee_salary
) AS priority_table;