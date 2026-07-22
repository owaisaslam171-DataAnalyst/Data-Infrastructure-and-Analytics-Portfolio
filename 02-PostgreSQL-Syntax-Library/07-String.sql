--string

select length('skyfall');

select 
first_name , length(first_name) as Length
from employee_demographics
order by length asc
;
select 
upper('sky') 
;

select 
first_name , upper(first_name) 
from employee_demographics
;

select upper(first_name) from employee_demographics; 

--Trim--

select trim('     sky     ');
select ltrim('     sky     ');
select Rtrim('     sky     ');

--substring
select 
first_name , 
left(first_name,4) as First_4_alph ,
right(first_name,2) as last_2_alph , 
birth_date,
--substring(birth_date::text  from 6 for 2) as birth_month
 extract(month from birth_date) as birth_month-- this and above is same
from employee_demographics;

--REPLACE

select first_name , replace (first_name , 'A' , 'z')
from employee_demographics;

--LOCATE/POSITION

select position ('W' IN 'OWAIS' ); --output is 2
select strpos('OWAIS' , 'W'); --output is 2

select * from employee_demographics;
select first_name from employee_demographics;
select first_name , position ('An' in first_name) as symbol_indes from employee_demographics;
select first_name , strpos(lower(first_name) , 'ai') as symbol_index from employee_demographics; 

-- concatination -> to merge two columns into single
select 
first_name , last_name ,
concat(first_name ,' ',last_name) as full_name
from employee_demographics;