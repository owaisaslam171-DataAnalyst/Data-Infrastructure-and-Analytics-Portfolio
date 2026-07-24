

select *  from layoffs_staging2;

select to_char("date" , 'YYYY-MM') as month , sum(total_laid_off::integer) 
from layoffs_staging2
where "date" is not null
group by to_char("date" , 'YYYY-MM')
order by 1 asc


;
UPDATE layoffs_staging2
SET total_laid_off = NULL
WHERE TRIM(total_laid_off) = '' 
   OR TRIM(UPPER(total_laid_off)) = 'NULL';
   
  ALTER TABLE layoffs_staging2 
ALTER COLUMN total_laid_off TYPE INTEGER USING total_laid_off::INTEGER;