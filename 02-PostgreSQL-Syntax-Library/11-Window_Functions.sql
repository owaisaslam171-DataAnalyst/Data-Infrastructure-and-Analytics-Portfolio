-- window function

select * from employee_demographics;
select * from employee_salary;

select
--gender , avg(salary) over(partition by gender)-- this work fine but shows lot of numbers after decimal which looks bad
/*distict is used because it shows all males and females*/ 
distinct  gender , trunc( avg(salary) over (partition by gender) , 2) -- this will trunc (show only value before decimal if range not given but we set range '2' so it will also show 2 number after decimal )
--distinct gender , left(avg(salary) over(partition by gender)::text , 8)  -- it will als work but first convert integer to string and show first 8 integers or range you give
from employee_demographics dem
join employee_salary sal
on 
dem.employee_id = sal.employee_id 
;

select
--gender , avg(salary) over(partition by gender)-- this work fine but shows lot of numbers after decimal which looks bad
dem.first_name , gender , sal.salary , trunc( sum(salary) over (partition by gender order by dem.employee_id) , 2) -- this will trunc (show only value before decimal if range not given but we set range '2' so it will also show 2 number after decimal )
--distinct gender , left(avg(salary) over(partition by gender)::text , 8)  -- it will als work but first convert integer to string and show first 8 integers or range you give
from employee_demographics dem
join employee_salary sal
on 
dem.employee_id = sal.employee_id 
;


select dem.employee_id , dem.first_name , dem.last_name , gender , salary ,
row_number () over (partition by gender order by salary desc) , -- it will show row number
rank () over (partition by gender order by salary desc) , -- it give rank to salary but if salaries are same then put in same rank and rank next salary by skipping next number, like in rank 5 there are twos salaries, it assign both 5 rank and assign 7 to next and skip 6
dense_rank  () over (partition by gender order by salary desc)-- it also rank salary but if salaries are same then put in same rank and rank next salary from very next number like in rank 5 there are twos salaries, it assign both 5 rank assign 6 
from employee_demographics dem
join employee_salary sal
on 
dem.employee_id = sal.employee_id 
;
