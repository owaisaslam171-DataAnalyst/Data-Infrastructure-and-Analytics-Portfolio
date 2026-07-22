--JOINS
--INNER JOINS, OUTER JOINS, SELF JOINS--

select * from employee_demographics;
select * from employee_salary;

--JOINS ARE USED TO COMBINE TWO TABLES HAVING SAME COLUMN OR SAME DATA IN COLUMN (COUMN NAME NOT MUST BE SAME)
--inner join->only fetch and show same data in both tables
--left join-> fetch and show left table whole data and show null in row in right table if something is missing
--right join -> fetch and show right table whole data and show null in row in left table if something is missing
--self join -> table tied byitself


								--INNER JOIN--BY DEFAULT THE KEYWORD JOIN REPRESENTS INNER JOIN

select * from employee_demographics as dem
inner join employee_salary sal
on dem.employee_id = sal.employee_id 
;-- it will show whole two columns where employee id is same --like it leave rwo where employee
-- id is "2" because one table lack "2"

select dem.employee_id , dem.first_name , age , occupation from employee_demographics as dem
inner join employee_salary as sal
on dem.employee_id = sal.employee_id  
;--it will show only employee id from emp_demog, first name from emp_demog, age and occupation
-- why we gave table reference with employee id and first name because both tables have coumn naming employee id and first name 
-- so we told sql to choose from this table but age and occupation are only in one table
--lets say column gender is also only in emloyee_demo si if we want to show gender also then we write it as below without table reference

select dem.employee_id , dem.first_name , gender , age , occupation  from employee_demographics dem
inner join employee_salary as sal
on dem.employee_id = sal.employee_id 
;
--did you notice that on replacing tables name some time we use as and some time not, both are same , if we use as then sql understand it means to rename 
-- but if not write "as" still sql understand by it self then it have to replace 
select dem.employee_id , dem.first_name , gender , age , occupation  from employee_demographics dem
inner join employee_salary as sal
on dem.employee_id = sal.employee_id 
where (age >=40 and gender = 'Male')
;-- use of where statement in joins

							--OUTER JOINs--
	-- left join , right join, left outer join, right outer join--
--the left join take everything from left even its there is no join and return what matches with right table and right join vice virsa

--left join
select * from employee_demographics as dem
left join employee_salary as sal
on dem.employee_id = sal.employee_id 
;--it takes everything from left table and show just those values from right table which are matched with left table employee id like employee_id "2" is not 
-- present in left table but pressent in right but id will not show in output because it didnt matched
select * from employee_demographics as dem
right join employee_salary as sal
on dem.employee_id = sal.employee_id
;--it takes everything from right table and show just those values from left table which are matched with left table employee id like employee_id
-- and also show those values which are not matched and show null in left table row like right table also show row og employee id =2 and show null in left table row

select * from employee_salary as sal
left join employee_demographics as dem 
on sal.employee_id = dem.employee_id 
;-- we can change table orders --table name after "from considered left" and table name after join considered "right"
select * from employee_salary as sal
right join employee_demographics as dem 
on sal.employee_id = dem.employee_id 
;

--self join
select * from employee_salary emp1
join employee_salary emp2
on emp1.employee_id = emp2.employee_id 
;
select 
emp1.employee_id as emp_santa,
emp1.first_name as first_name_santa,
emp1.last_name as last_name_santa,
emp2.employee_id as emp_santa,
emp2.first_name as first_name_santa,
emp2.last_name as last_name_santa
from employee_salary emp1
join employee_salary emp2
on emp1.employee_id + 1 = emp2.employee_id 
;

-- join multiple tables 
select * from employee_demographics as dem
inner join employee_salary as sal 
on dem.employee_id = sal.employee_id
inner join parks_departments as pd 
on sal.dept_id = pd.department_id 
;--in this query we combine/tied 3 tables even table 3 have no same column and values with table 1 but table have have same column with table 2 and table 2 have same with table 3 
