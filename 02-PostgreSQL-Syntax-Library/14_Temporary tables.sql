-- it make temporary table which last until we close the sql  and reopen it and worked in all windows 
-- syntax


--this is the first method if we want to create simply new temp table
create temporary table temp_table
(
id int primary key,
first_name varchar(50),
last_name varchar(50),
favrt_movie varchar(100)

);
select * from temp_table;

insert into temp_table
values
(1,'owais','aslam','vikings'),
(2,'sana','rustam','drama');

--2nd method if we want to make new temporary table by getting values from any other table by putting any condition

create temporary table temp_table2 as 
select * from employee_salary 
where salary >=50000;

select * from temp_table2;