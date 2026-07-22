
--Limit & OFFSET--
--limit is used for like if we want the table data but not all rows, we want to show data just first 3 rows then we set limit 2 3  
-- offset is used for like if we want the table data but not all rows, we want to show data starting from 3rd row then we set offset to 2
select * from employee_demographics;

select * from employee_demographics ed order by age desc;

select * from employee_demographics order by age desc 
limit 3; --it will show only first 3 rows

select * from employee_demographics order by age desc 
limit 7 offset 2; --it will skip first 2 rows because we set offset to (2) and read one after first 2

select * from employee_demographics where gender = 'Female' order by age desc limit 7 offset 2;

--Aliasing--
--Aliasing is used for rename column name 
--we use "AS" for aliasing
select gender , avg(age) as Avg_age  from employee_demographics  group by gender;--it change avg(age) to proper name Avg_age

select gender , avg(age) as Avg_age  from employee_demographics  group by gender having  avg(age) > 40;
-- as we rename newly created column "avg(age)->by formula" but it will execute right after when whole remaining query executed so we 
--cannot use Avg_age in having because on time of execution having dont know what Avg_AGE IS
select gender , avg(age) Avg_age  from employee_demographics  group by gender having  avg(age) > 40;-- IT is not MUST to USE "AS" if WE DONT write "AS" STILL IT WILL work SAME

/*When you hit execute, the database engine processes query clauses in this exact sequential order:1. FROM / JOIN (Tables & Aliases are registered here)
2. WHERE       (Row-level filtering)
3. GROUP BY    (Grouping arrays)
4. HAVING      (Group-level filtering)
5. SELECT      (Column definitions & Column Aliases are created here)
6. ORDER BY    (Final sorting)
*/