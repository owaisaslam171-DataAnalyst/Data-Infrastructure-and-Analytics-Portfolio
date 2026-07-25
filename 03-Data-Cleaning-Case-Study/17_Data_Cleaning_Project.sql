select * from layoffs;

-- whenever to clean data its recommended to make copy of it first then like layoff staging
--1. whenever to clean data its recommended to make copy of it first then like layoff staging
--2. Remove all duplicates
--3. Standardize the data
--4. Null values or blank values
--5. Remove any column 

create table layoffs_staging -- creating new table same as real
(
like layoffs
);

insert into layoffs_staging -- copying data from old table to new
select * from layoffs;

select * from layoffs_staging;
-- to check duplicate we use rom num over partition by 




--1st we identift
select * , 
row_number () over (
partition by company , location , industry , total_laid_off , percentage_laid_off , "date" , stage , country , funds_raised_millions) as row_num
from layoffs_staging;



--then only show duplicate rows by subquery
select * from --using sub query to check value appeared more than one 
(
	select * , 
row_number () over (
partition by company , location , industry , total_laid_off , percentage_laid_off , "date" , stage , country , funds_raised_millions) as row_num
from layoffs_staging
)
where row_num > 1;



-- only show duplicate rows by CTE
with duplicate_cte as ----using CTE to check value appeared more than one
(
	select * , 
row_number () over (
partition by company , location , industry , total_laid_off , percentage_laid_off , "date" , stage , country , funds_raised_millions) as row_num
from layoffs_staging
)
select * from duplicate_cte where row_num > 1;



--now deleting duplicate rows
--1st create new table
CREATE TABLE public.layoffs_staging2 (
	company varchar(50) NULL,
	"location" varchar(50) NULL,
	industry varchar(50) NULL,
	total_laid_off varchar(50) NULL,
	percentage_laid_off varchar(50) NULL,
	"date" varchar(50) NULL,
	stage varchar(50) NULL,
	country varchar(50) NULL,
	funds_raised_millions varchar(50) null,
	row_num int
);

--2nd insert value into table using row number function

insert into layoffs_staging2
select * , 
row_number () over (partition by company , location , industry , total_laid_off , 
percentage_laid_off , "date" , stage , country , funds_raised_millions)
as row_num
from layoffs_staging; 

delete from layoffs_staging2 where row_num > 1;

select * from layoffs_staging2 where row_num > 1;



----standardizing data
select * from layoffs_staging2;
--check spaces over cmpany table
select company , trim(company) from layoffs_staging2; 

update layoffs_staging2
set company = trim(company); 

--2nd check list of duplicates like crypto , cryptocurrency , crypto currency , crypto_currency
select distinct industry from layoffs_staging2;

SELECT industry, COUNT(*)
FROM layoffs_staging2
GROUP BY industry
ORDER BY industry ASC;


select * from layoffs_staging2 where industry like  'Crypto%';

update layoffs_staging2 
set industry = 'Crypto'
where industry like 'Crypto%';

--now trim industry column
update layoffs_staging2
set industry = trim(industry); 

--now location column
select distinct location from layoffs_staging2 order by location asc; 

update layoffs_staging2
set location = trim(location);-- it looks fine go to next column

select * from layoffs_staging2;
--now country column
select distinct country from layoffs_staging2 order by country asc ; -- "shows duplicate like United States and United States.""

select distinct country , trim(trailing '.' from country)
from layoffs_staging2
order by 1;

update layoffs_staging2
set country = trim(trailing '.' from country)
where country like 'United States.';


--
--now next column
select * from layoffs_staging2;
-- now date column
select 
date , to_date("date" , 'MM/DD/YYYY' ) 
from layoffs_staging2;

UPDATE layoffs_staging2
SET "date" = TO_CHAR(TO_DATE("date", 'MM/DD/YYYY'), 'YYYY-MM-DD')
WHERE "date" IS NOT NULL AND "date" != '' AND TRIM(UPPER("date")) != 'NULL';

UPDATE layoffs_staging2
SET "date" = NULL
WHERE TRIM(UPPER("date")) = 'NULL' OR "date" = '';

ALTER TABLE layoffs_staging2 
ALTER COLUMN "date" TYPE DATE USING "date"::DATE;

SELECT "date" 
FROM layoffs_staging2 
LIMIT 5;




SELECT column_name, data_type 
FROM information_schema.columns 
WHERE table_name = 'layoffs_staging2' 
  AND column_name = 'date';


-- 3rd step now Null values or blank values
 
 select * from layoffs_staging2
 where industry is null
 or industry = 'NULL';

select * from layoffs_staging2
where percentage_laid_off = '0.15' order by company asc;

-- the air bnb company have some empty fields in  industry column and some have value = travel, so we get industry from one row and put on empty row respectively with company name 
select t1.company , t2.company  , t1.industry , t2.industry  
from layoffs_staging2 t1
join layoffs_staging2 t2
on 
t1.company = t2.company
where 
(t1.industry is null or t1.industry ='')
and t2.industry is not null ;

update layoffs_staging2
set industry  = null 
where industry = '';

update layoffs_staging2 t1
set industry = t2.industry
from layoffs_staging2 t2
where t1.company = t2.company
and t1.industry is null 
and t2.industry is not null;

select * from layoffs_staging2
where (total_laid_off is null or total_laid_off = 'NULL');
--and (percentage_laid_off is null or percentage_laid_off = 'NULL' );

--4th step delete extra rows
--like the main columns for whome whole table created . in this total_laid_off and percentage_laid_off are main columns
--if is there any row in which both columns are empty then it means whole row is use less, we can delete it


delete from layoffs_staging2 
where (total_laid_off is null or total_laid_off = 'NULL')
and (percentage_laid_off is null or percentage_laid_off = 'NULL' );

--extra column row_num  which we made to remove duplicate values, we can delete it now
alter table layoffs_staging2
drop column row_num;

select * from layoffs_staging2 order by company asc;
