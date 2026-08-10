select *
from layoffs_3
;

-- rank company acc to total_laid_off in desc
-- filter only top 5 by year

select company,year(`date`) `Year`,sum(total_laid_off) as total_laid_off,
dense_rank() over()
from layoffs_3
where year(`date`) is not null 
group by company,`Year`
order by total_laid_off desc ;

-- adding dense_rank

with dense_rank_cte as
(select company,year(`date`) `Year`,sum(total_laid_off) as total_laid_off
from layoffs_3
where year(`date`) is not null 
group by company,year(`date`)
order by total_laid_off desc
)
select *,dense_rank() over(partition by `Year`order by total_laid_off desc) ranking
from dense_rank_cte;

-- approach 1 --

with company_rank_cte as
(with dense_rank_cte as
(select company,year(`date`) `Year`,sum(total_laid_off) as total_laid_off
from layoffs_3
where year(`date`) is not null 
group by company,year(`date`)
order by total_laid_off desc
)
select *,dense_rank() over(partition by `Year`order by total_laid_off desc) ranking
from dense_rank_cte
)
select *
from company_rank_cte
where ranking <=5;

-- approach 2

with dense_rank_cte as
(select company,year(`date`) `Year`,sum(total_laid_off) as total_laid_off
from layoffs_3
where year(`date`) is not null 
group by company,year(`date`)
order by total_laid_off desc
), company_rank_cte as
(
select *,dense_rank() over(partition by `Year`order by total_laid_off desc) ranking
from dense_rank_cte
)
select *
from company_rank_cte
where ranking <=5;

-- rolling total for each company based on year

select `date`,total_laid_off
from layoffs_3
order by total_laid_off desc;


select `date`,sum(total_laid_off)
from layoffs_3
group by `date`
order by sum(total_laid_off) desc;

-- creating months

select substring(`date`,1,7) as `month`,sum(total_laid_off) as tot_off
from layoffs_3
where substring(`date`,1,7) is not null
group by `month`
order by `month` asc;

-- creating cte for rolling total

with Rolling_Total as
(
 select substring(`date`,1,7) as `month`,sum(total_laid_off) as total_off
 from layoffs_3
 where substring(`date`,1,7) is not null
 group by `month`
 order by `month` asc
 )
 select `month`,total_off,sum(total_off) over(order by `month`) as rolling_total
 from Rolling_Total;
 
 select *
 from layoffs_3;
 
-- highest tot num of layoffs by industry

select 
    industry,
	sum(total_laid_off) as
    total_laid_off
from layoffs_3
where industry is not null
group by industry
order by total_laid_off desc;

-- top 3 countries with highest total layoffs

select *
from layoffs_3;

SELECT 
    country,
    sum(total_laid_off) AS total_laid_off
FROM layoffs_3
WHERE country is not null
GROUP BY country
ORDER BY total_laid_off DESC
LIMIT 3;

-- year in which max no. of employees laid off

select *
from layoffs_3;

SELECT date,total_laid_off
FROM layoffs_3;

-- approach 1

SELECT 
	year(`date`) as year,
    sum(total_laid_off)
FROM layoffs_3
GROUP BY year(`date`)
ORDER BY sum(total_laid_off) DESC
LIMIT 1;

-- approach 2

WITH highest_laid_off AS
(
   SELECT 
	 YEAR(`date`) as year,
     sum(total_laid_off) as tot_off
   FROM layoffs_3
   WHERE `date` IS NOT NULL
   GROUP BY YEAR(`date`)
)
SELECT *
FROM highest_laid_off
ORDER BY tot_off DESC
LIMIT 1;

-- top 3 industry with high avg layoffs per company

select *
from layoffs_3;

SELECT 
    industry,
    avg(total_laid_off) AS avg_off
FROM layoffs_3
GROUP BY industry
ORDER BY avg_off DESC
LIMIT 3;

-- each year find country that had highest total layoffs

SELECT
    year(`date`) AS year,
    country,
    sum(total_laid_off) AS tot_off
FROM layoffs_3
GROUP BY year(`date`),country;

WITH high_tot_off AS
(
   SELECT
    year(`date`) AS year,
    country,
    sum(total_laid_off) AS tot_off
   FROM layoffs_3
   WHERE year(`date`) is not null
   GROUP BY year(`date`),country
)
 SELECT 
	*,
    dense_rank() over(partition by `year`order by tot_off desc) AS ranking
 FROM high_tot_off
 ;
 
 -- approach 1
 
 WITH high_off_country AS
(WITH high_tot_off AS
(
   SELECT
    year(`date`) AS year,
    country,
    sum(total_laid_off) AS tot_off
   FROM layoffs_3
   WHERE year(`date`) is not null
   GROUP BY 
     year(`date`),
     
     country
)
(
 SELECT 
	*,
    dense_rank() over(partition by `year`order by tot_off desc) AS ranking
 FROM high_tot_off
 )
 )
 SELECT *
 FROM high_off_country
 WHERE ranking = 1;
 
 -- for each year, find top 3 companies with highest total lay offs
 
 SELECT 
     year(`date`) AS year,
     company,
     sum(total_laid_off) as tot_layoffs
 FROM layoffs_3
 GROUP BY company,year(`date`)
 ORDER BY tot_layoffs DESC;
 
 WITH high_tot_off AS
 (
   SELECT 
     year(`date`) AS year,
     company,
     sum(total_laid_off) as tot_layoffs
   FROM layoffs_3
   WHERE year(`date`) IS NOT NULL
    AND total_laid_off IS NOT NULL
   GROUP BY company,year(`date`)
 ),top_3 AS
 (
  SELECT
     *,
     dense_rank() OVER(PARTITION BY `year`order by tot_layoffs DESC) AS ranking
  FROM high_tot_off
 )
 SELECT *
 FROM top_3
 WHERE ranking <=3;
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
-- approach 2

WITH high_tot_off AS
(
   SELECT
    year(`date`) AS year,
    country,
    sum(total_laid_off) AS tot_off
   FROM layoffs_3
   WHERE year(`date`) is not null
   GROUP BY 
     year(`date`),
     country
),high_off_country AS
(
 SELECT 
	*,
    dense_rank() over(partition by `year`order by tot_off desc) AS ranking
 FROM high_tot_off
 )
 SELECT *
 FROM high_off_country
 WHERE ranking = 1; 
 
 
 
 














































