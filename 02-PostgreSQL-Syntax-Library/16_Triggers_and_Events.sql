

-----Triggers

/*create trigger emp_insert
after insert on employee_salary
for each row 
as $$
begin 
	insert into employee_demographics(employee_id , first_name , last_name)
	values(new.employee_id , new.first_name , new.last_name);
end;
$$ LANGUAGE plpgsql;*/ 
--above code is for mysql


--------------------------------------------------------------------------------------------------------------------------------------------
--TRIGGERS are used for if we insert data in table A and and table B has also some or all comuns same with table A and we have to put 
--same data also in table B after inserting in table A, at this point triggers are used to automatically insert that data in table B also 
-- we doesnt need to do it manually
--------------------------------------------------------------------------------------------------------------------------------------

--In PostgreSQL, you cannot attach code blocks (AS $$ ... $$) directly to a CREATE TRIGGER statement.Instead, 
--Postgres requires a two-step process:Create a Trigger Function 
--that contains your logic and returns a special type called TRIGGER.Create the Trigger itself, 
--which points to that function.Here is the correct way to write this. 

--now this is function in which we made our logic 
create or replace function emp_insert_fun()
returns trigger as $$
begin
	insert into employee_demographics(employee_id , first_name , last_name)
	values(new.employee_id , new.first_name , new.last_name);
	return new ;
end;
$$ LANGUAGE plpgsql;


--here we make trigger and call our function within trigger
create trigger emp_insert_demo
after insert on employee_salary
for each row 
execute function emp_insert_fun();

select * from employee_salary;

select * from employee_demographics;

insert into employee_salary 
values
(14 , 'alex' , 'donaven' , 'teacher' , 105000 , null);
