
--CTE
--COMMON TABLE EXPRESSIONS

select 
gender , avg(salary) , max(salary) , min(salary) , count(salary)  
from employee_demographics dem
join
employee_salary sal
on 
dem.employee_id = sal.employee_id 
group by gender
;

--now with CTE (WE GIVE OUR WHOLE QUERY OUTPUT A NAME FOR THIS WE USE KEYWORD "WITH")

with CTE_example as
(
select 
gender , avg(salary) , max(salary) , min(salary) , count(salary)  
from employee_demographics dem
join
employee_salary sal
on 
dem.employee_id = sal.employee_id 
group by gender
)
select * from CTE_example
;
--we can also assign alias or column ane in cte brackets

with CTE_example (gender , avg_salary , max_salary , min_salary , count_salary) as 
(
select 
gender , avg(salary) , max(salary) , min(salary) , count(salary)  
from employee_demographics dem
join
employee_salary sal
on 
dem.employee_id = sal.employee_id 
group by gender
)
select * from CTE_example
;

-- basically CTE is uded to execute more than two queries/results at same time from same table or different 

with cte_exp1 as 
(
  select employee_id , gender , birth_date
  from employee_demographics
  where birth_date > '1985-01-01'
),
 cte_exp2 as 
(
  select employee_id , salary
  from employee_salary
  where salary > 50000
)
select * from 
cte_exp1
join
cte_exp2
on cte_exp1.employee_id = cte_exp2.employee_id 
;














