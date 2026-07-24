-- stored procedure

select * from employee_salary;

select * from employee_salary
where salary >= 50000;

-- STORED PROCEDURES ARE JUST LIKE FUNCTIONS IN PROGRAMMING,  we do something in function and call the function when needed

create procedure larger_salries()
select * from employee_salary
where salary >= 50000; -- thos throws error because MySQL allows direct SELECT queries inside procedures, but PostgreSQL requires an explicit FUNCTION wrapping a RETURN QUERY block using $$ boundaries and a specified language handler.

-- DROP FUNCTION larger_salaries(integer);

CREATE OR REPLACE FUNCTION larger_salaries()
RETURNS SETOF employee_salary --(emp_id INT, f_name VARCHAR(50), l_name VARCHAR(50), emp_salary INT, d_id INT) 
AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM employee_salary
    WHERE salary >= 50000;
END;
$$ LANGUAGE plpgsql;

select * from larger_salaries();

		--

--now with parameters
CREATE OR REPLACE FUNCTION larger_salaries1(sal int)
RETURNS SETOF employee_salary --(emp_id INT, f_name VARCHAR(50), l_name VARCHAR(50), emp_salary INT, d_id INT) 
AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM employee_salary
    WHERE salary >= sal;
END;
$$ LANGUAGE plpgsql;

select * from larger_salaries1(50000);

--				--

--now two condition in our function/procedure
CREATE OR REPLACE FUNCTION larger_salaries2()
RETURNS SETOF employee_salary 
AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM employee_salary
    WHERE salary >= 50000;
   RETURN QUERY
    select * 
    from employee_salary
    where salary < 50000;
END;
$$ LANGUAGE plpgsql;

select * from larger_salaries2();

--			--


-- now same like above two condition but with one parameters
CREATE OR REPLACE FUNCTION larger_salaries3(sal int)
RETURNS SETOF employee_salary 
AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM employee_salary
    WHERE salary >= sal;
   RETURN QUERY
    select * 
    from employee_salary
    where salary < sal;
END;
$$ LANGUAGE plpgsql;

select * from larger_salaries3(22000);

--				---	----			---

-- now same like above two condition but with two parameters
CREATE OR REPLACE FUNCTION larger_salaries4(sal1 int , sal2 int)
RETURNS SETOF employee_salary 
AS $$
BEGIN
    RETURN QUERY
    SELECT *
    FROM employee_salary
    WHERE salary >= sal1;
   RETURN QUERY
    select * 
    from employee_salary
    where salary < sal2;
END;
$$ LANGUAGE plpgsql;

select * from larger_salaries4(50000 , 25000); --it will show one record less because we set > 50k and < 25 k, and one salary in exactly 25 k so it skips that



--it shows id, fname, lname, salary of id which we provide in parameter
create or replace function get_sal_by_id(emp_id int)
returns table (empl_id int , f_name varchar(50) , l_name varchar(50) , sal int )
as $$
begin
	return query
	select 
	employee_id , first_name , last_name , salary
	from employee_salary
	where employee_id = emp_id;
end;
$$ LANGUAGE plpgsql;

select * from get_sal_by_id(1);


