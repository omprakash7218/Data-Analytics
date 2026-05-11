
SELECT *
FROM  world_layoffs.layoffs;

-- 1. remove duplicate 
-- 2. standardize the data 
-- 3. Null values or blank values
-- 4. remove any column it is of no use

create table  layoffs_staging
like layoffs;

select * from layoffs_staging;
insert layoffs_staging select * from layoffs;

select * from layoffs_staging;

select * ,
 row_number() over (
 partition by company , industry , total_laid_off, percentage_laid_off, `date` 
 ) as row_num
 from layoffs_staging;
 
 with duplicate_cte as (
select * ,
 row_number() over (
 partition by company ,location, industry , total_laid_off, percentage_laid_off, `date` ,
 stage , country , funds_raised_millions
 ) as row_num
 from layoffs_staging )
select * from duplicate_cte 
where row_num>1;

select * from layoffs_staging
where company = "Cazoo";
delete from duplicate_cte
where row_num > 1;

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL, `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select * from layoffs_staging2
where row_num>1;


select * from layoffs_staging2;
insert into layoffs_staging2
select * ,
 row_number() over (
 partition by company ,location, industry , total_laid_off, percentage_laid_off, `date` ,
 stage , country , funds_raised_millions
 ) as row_num
 from layoffs_staging ;

select * from layoffs_staging2;

delete  from layoffs_staging2
where row_num >1 ;
select * from layoffs_staging2
where company = 'Casper'
;

-- standardizing data 
select company ,trim(company) from layoffs_staging2;

update layoffs_staging2
set company = trim(company) ;



select * from layoffs_staging2;

select  distinct industry from layoffs_staging2
order by industry;

select * from layoffs_staging2 where industry like "crypto%";

update layoffs_staging2 

set industry = 'Crypto'
where industry like '%rypto%';

select distinct industry from layoffs_staging2;
select * from layoffs_staging2;

select distinct country from  layoffs_staging2
order by country
;
update layoffs_staging2
set country = 'USA'
where country like "United Sta%"
;
-- second way to do the above 

-- select distinct country, trim(trailing '.' from country)
-- from layoffs_staging2
-- order by 1;

select `date`,
str_to_date(`date` ,'%m/%d/%Y') from layoffs_staging2;


update layoffs_staging2
set `date` = str_to_date(`date` ,'%m/%d/%Y') ;

select * from layoffs_staging2;

alter table layoffs_staging2
modify column `date` date;


-- droping a column that is no longer of importance to us

alter table layoffs_staging2
drop column row_num;

select * from layoffs_staging2;


-- If I want to delete  the rows 
-- which has a null value for both the column named 
-- total_laid_off and percentage_laid_off

delete from layoffs_staging2
where total_laid_off is null and percentage_laid_off is null;

select * from layoffs_staging2
where total_laid_off is null  AND percentage_laid_off is null;


-- Let's populate the industry of common company where in one we have a data and in the other we do not

-- example 

 select * from layoffs_staging2
 where company like "%irbn%";
 
 update  layoffs_staging2 
	 set industry = null where industry = '';
 
 select * from layoffs_staging2 st1
 join layoffs_staging2 st2
	 on st1.company = st2.company 
	 and st1.location = st2.location
	where st1.industry is null and st2.industry is not null;


update layoffs_staging2 st1
	join layoffs_staging2 st2
    on st1.company = st2.company 
    set st1.industry = st2.industry
    where st1.industry is null and st2.industry is not null;
    





