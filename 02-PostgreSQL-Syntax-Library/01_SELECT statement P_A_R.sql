select * from employee_demographics;
select first_name, birth_date, age from employee_demographics;
select first_name, birth_date, age, age +10  from employee_demographics;
--PEMDAS (parantheseis, exponent, multiplication, division, addition, substraction)
select first_name, birth_date, age, (age +10)*10  from employee_demographics;

--DISTINCT (USE FOR GETTING UNIQUE VALUES IN COLUMN)-- IT WILL NOT APPLY TO TWO COLUMNS IF ONE HAVE NO UNIQUE VALUES
--DISTINCT
select distinct gender from employee_demographics;
--DISTINCT