select * from employee_demographics;

--WHERE
--equal to
select * from employee_demographics where first_name ='Tom';

select * from employee_salary;
--greater than equal to
select * from employee_salary where salary >= 50000;
--less than equal to
select * from employee_salary where salary <= 50000;

select * from employee_demographics where gender ='Female';
--not equal to 
select * from employee_demographics where gender !='Female';
--date comparison standard sql format (yyyy-mm-dd)
select * from employee_demographics where birth_date >'1985-01-01';

--Logical Operators   ---  AND OR NOT

select * from employee_demographics where birth_date >'1985-01-01' and gender ='Male';

select * from employee_demographics where birth_date >'1985-01-01' or  gender ='Male';

select * from employee_demographics where birth_date >'1985-01-01' or not  gender ='Male';

--use of paranthesis() in where stataemnt 
select * from employee_demographics where (first_name ='Leslie' and age = 44) or age > 55;

--LIKE statement --  %  --And (_)underscore
--alone LIKE is equal to "=" we have to add % sign or underscore(_) sign
select * from employee_demographics where first_name like 'Jerry'; 
--  (%) means anayword or alphabet can be here 
-- a% -> means specificaaly starts with a but after a it can be any alphabet or alphabets
-- %y -> means specificaaly ends with y but before y it can be any alphabet or alphabets
select * from employee_demographics where first_name like 'Jer%';
select * from employee_demographics where first_name like '%err%';
select * from employee_demographics where first_name like '%y';

--underscore means number of characters/alphabets
-- % vs _ -- % doesnot define number of alphabets but underscore(-)defines number of alphabets
-- like if we write (a__)(a+two underscores) it means should start with a and only two alphabets after a
select * from employee_demographics where first_name like 'A__';--output= Ann
select * from employee_demographics where first_name like 'A___';--output Andy
select * from employee_demographics where first_name like 'A____';--output April
select * from employee_demographics where first_name like 'A%'; --output Ann,Andy,April
-- but if we want to start with "A" and after A there are atleast 3 or more than 3 alphabets, then name shown
select * from employee_demographics where first_name like 'A___%';
