-- DATA CLEANING SQL PROJECT 
-- 1. Check for duplicates and remove if any
-- 2. Standardize data and fix errors
-- 3. Look at null values and see what to be removed 
-- 4. Remove any columns and rows that are not necessary

Select * from layoffs;

-- Making a copy so that raw data is protected

Create table layoffs_stagging like layoffs;

Select * from layoffs_stagging;

Insert into layoffs_stagging
select * from layoffs;

-- 1. Check for duplicates and remove if any
-- Helps to find out the duplicates present 
 
WITH DUPLICATE_CTE AS 
(Select *, ROW_NUMBER() OVER(PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions ) AS row_nub
from layoffs_stagging
)
Select * from DUPLICATE_CTE WHERE row_nub >1;

-- Now deleteing out the duplicates present 
-- Firsrt we need to add a primary key 

Alter table layoffs_stagging
add column id INT AUTO_INCREMENT primary key ;

WITH DEL_DUPLICATE_CTE AS 
(SELECT *, ROW_NUMBER() OVER(PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions ) AS row_nub
from layoffs_stagging
)
Delete from layoffs_stagging WHERE id IN (SELECT id FROM DEL_DUPLICATE_CTE id WHERE row_nub >=2);

-- 2. Standardize Data
 
 -- Trimming waste spaces from names
 Select company, TRIM(company) from layoffs_stagging;
 update layoffs_stagging 
 set company = TRIM(company);

-- Similar industry has to be same
Select distinct industry from layoffs_stagging;

Update layoffs_stagging
Set industry = 'Crypto'
Where industry like 'Crypto%';

Select * from layoffs_stagging where industry like 'crypto%';

-- Countries
Select distinct country from layoffs_stagging order by 1;

Update layoffs_stagging
set country = trim(trailing '.' from country )
where country like 'United States%';

-- Converting date 
Select `date`, str_to_date(`date`, '%m/%d/%Y')  from layoffs_stagging;

Update layoffs_stagging
set `date` = str_to_date(`date`, '%m/%d/%Y');

Alter table layoffs_stagging
modify column `date` date; 

-- 3. Look at null values
-- industry names missing out can be filled 
SELECT * from layoffs_stagging;

SELECT * from layoffs_stagging where industry = '' or industry is null ;
Update layoffs_stagging
set industry = null where industry = '' or industry is null;

Select *,t1.industry, t2.industry from layoffs_stagging t1 join layoffs_stagging t2
on t1.company=t2.company and t1.location=t2.location 
where t1.industry is null and t2.industry is not null
;

Update layoffs_stagging t1 join layoffs_stagging t2
on t1.company=t2.company 
set t1.industry = t2.industry 
where t1.industry is null and t2.industry is not null;

-- 4. Remove any columns and rows
SELECT * from layoffs_stagging;

Select * from layoffs_stagging
Where total_laid_off IS NULL
and percentage_laid_off IS NULL;

-- Delete Useless data we can't really use
delete from layoffs_stagging where  total_laid_off is NULL
and percentage_laid_off is NULL;

-- Deleting id column that was initially added 
Alter table layoffs_stagging 
drop column id ;

Select * from layoffs_stagging;