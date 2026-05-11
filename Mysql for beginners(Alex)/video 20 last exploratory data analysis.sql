-- exploratory data analysis

select * from layoffs_staging2;

select max(total_laid_off), 
min(total_laid_off), 
avg(total_laid_off) ,
 max(percentage_laid_off) , 
avg(percentage_laid_off) 
from layoffs_staging2;


select * from layoffs_staging2 
	where percentage_laid_off = 1
    order by total_laid_off desc;
    

select * from layoffs_staging2 
	where percentage_laid_off = 1
    order by funds_raised_millions desc;  
    
    
select company  , sum(total_laid_off) from layoffs_staging2
group by company
order by 2 desc ;

select * from layoffs_staging2;

SELECT  MIN(`date`)
, max(`date`)
from layoffs_staging2;

select industry, sum(total_laid_off)  sum_laidoff from world_layoffs.layoffs_staging2
group by industry 
order by 2 desc;

select industry , sum(total_laid_off) From layoffs_staging2
	group by industry
    order by 2 desc;

select year(`date`) , sum(total_laid_off) From layoffs_staging2
	group by year(`date`)
    order by 2 desc;


select month(`date`) , sum(total_laid_off) from layoffs_staging2 
group by month(`date`) order by 1 desc;

select (`date`) , sum(total_laid_off) from layoffs_staging2 
group by (`date`) order by 1 desc;


select stage , sum(total_laid_off) from layoffs_staging2 
group by stage order by 2 ;

select company , avg(percentage_laid_off) from layoffs_staging2
group by company  order by 2 desc;


select substring(`date` , 1,7) AS 	`month`
, sum(total_laid_off) from layoffs_staging2 
WHERE substring(`date` , 1,7) is not null
GROUP BY  `month` 
order by 1 asc
;

with rolling_total as (
select substring(`date` , 1,10) AS 	`month`
, sum(total_laid_off) as laid_off from layoffs_staging2 
WHERE substring(`date` , 1,10) is not null
GROUP BY  `month` 
order by 1 asc

) select `month` ,
laid_off ,sum(laid_off) over ( order by `month`)  as rollingtotal from rolling_total;

select company , year(`date`),
 sum(total_laid_off) from layoffs_staging2
 group by company 
 ,year(`date`)
 order by 3 desc;
 
 -- what if we want to make a table out off the above code 
 -- for that we will have to make a cte common table expression 
 
 
 with company_year as (
select company , year(`date`) as `year` ,
 sum(total_laid_off) laidoffs  from layoffs_staging2
 group by company 
 ,year(`date`)
),
 company_year_ranking as 
 (
 select  company , 
 `year` , 
 laidoffs, 
 
 
 dense_rank() over (partition by `year` order by laidoffs desc) as ranking
 from company_year
where year is not null 

)
select * from company_year_ranking
where ranking <= 5;


