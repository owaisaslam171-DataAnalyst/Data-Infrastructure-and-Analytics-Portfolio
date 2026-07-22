--UNION
--TO COMBINE TWO TABLES ROWS IN SINGLE OUTPUT
select * from employee_demographics;
select * from employee_salary;
select first_name  , last_name  from employee_demographics
union --union also work as DIDTINCT by DEFAULT
select first_name , last_name  from employee_salary;

select first_name  , last_name  from employee_demographics
union all --to SEE all data 
select first_name , last_name  from employee_salary;

select 
first_name , last_name , 'Old male' as Status
from employee_demographics
where age>40 and gender = 'Male'
union 
select 
first_name , last_name , 'Old female' as Status
from employee_demographics
where age>40 and gender = 'Female'
union 
select 
first_name , last_name , 'high paid employee' as Status
from employee_salary
where salary>70000
order by first_name , last_name 
;


select 
first_name , last_name ,
case 
	when age > 40 and gender = 'Male' then 'old male'
	when age > 40 and gender = 'Female' then 'old female'
end as status
from employee_demographics
where age > 40
union
select
first_name , last_name , 'high paid employee' as status
from employee_salary
where salary>70000
order by first_name , last_name 
;
select * from employee_salary;