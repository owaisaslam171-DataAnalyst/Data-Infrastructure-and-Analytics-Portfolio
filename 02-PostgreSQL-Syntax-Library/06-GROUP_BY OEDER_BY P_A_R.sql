--GROUP BY--

select * from employee_demographics;

select gender from employee_demographics group by gender; --here it is same as "DISTINCT"

--GROUP BY function is basically used for aggregate functions

select gender, avg(age) from employee_demographics group by gender;-- it will show average age of female is lower than male 
select first_name  , sum(age) from employee_demographics group by first_name ; --it never make group because every name is different, we can make group if there are categories cloumn like gender which is male, female, transgender or marital status like married or single

--no applying on column which have categories e.g gender
select gender, sum(age)  from employee_demographics group by gender ; --it willshow sum of female and male age

select gender, avg(age), max(age)  from employee_demographics group by gender;--we can add more than one aggregate function

select gender, avg(age), max(age) , min(age) , count(age)  from employee_demographics group by gender;
 
--NOW ORDER BY---

select * from employee_demographics order by first_name;-- (ASC) IT WILLORDER WHOLE table as PER first NAME in ASCENDING order by default

--NOW FOR DESCENDING
select * from employee_demographics order by first_name desc ;-- (DESC) IT WILLORDER WHOLE table as PER first NAME in DESCENDING order 
select * from employee_demographics order by gender ;
select * from employee_demographics order by gender , age ;
select * from employee_demographics order by gender,age  desc ;
select * from employee_demographics order by age , gender;--IT WILL show WRONG output BECAUSE column WE PLACED first is MOST IMPORATANT, in THIS QUERY WE PLACED AGE at first SO IT ORDERED by AGE SO GENDER in output is not in order
select * from employee_demographics order by 5,4; --WE CAN also USE column NUMBER instead of COLUMMN NAME (BUT NOT RECOMMENDED)

