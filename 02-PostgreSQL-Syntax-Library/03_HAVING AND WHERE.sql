select * from employee_demographics;

select gender , avg(age) from employee_demographics  group by gender having avg(age)>40 ;  
select gender , avg(age) from employee_demographics  group by gender having (avg(age)>40 or  avg(age)<39)  ;  

-- NOW WHERE--

select * from employee_salary;

select occupation , avg(salary)  from employee_salary group by occupation ; --shows all occupation and it just make group of occupation, like if occupation is samm ein two or more rows it will combine them and show their salary in average

select occupation , avg(salary)  from employee_salary where  occupation 
like '%Manager' group by occupation; --it will only show that occupation which contains manager in name 

select occupation , avg(salary)  from employee_salary where  occupation 
like '%Manager' group by occupation having avg(salary)>75000 ;-- if we want to get group of designations having manager in name and their avg salary >75000



