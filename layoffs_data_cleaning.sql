
select *,row_number() over(
                       partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions
                       ) as row_num
from layoffs_2;

select *
from (select *,row_number() over(
                       partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions
                       ) as row_num
from layoffs_2) duplicates
where row_num > 1;

select *
from layoffs_2
where company = 'Cazoo';


WITH duplicates_cte as
(select *
from (select *,row_number() over(
                       partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions
                       ) as row_num
from layoffs_2) duplicates
where row_num > 1)
select *
from duplicates_cte;

alter table layoffs_2 add row_num int;

CREATE TABLE `project1`.`layoffs_3` (
`company` text,
`location`text,
`industry`text,
`total_laid_off` INT,
`percentage_laid_off` text,
`date` text,
`stage`text,
`country` text,
`funds_raised_millions` int,
row_num INT
);

INSERT INTO `project1`.`layoffs_3`
(`company`,
`location`,
`industry`,
`total_laid_off`,
`percentage_laid_off`,
`date`,
`stage`,
`country`,
`funds_raised_millions`,
`row_num`)
SELECT `company`,
`location`,
`industry`,
`total_laid_off`,
`percentage_laid_off`,
`date`,
`stage`,
`country`,
`funds_raised_millions`,
		ROW_NUMBER() OVER (
			PARTITION BY company, location, industry, total_laid_off,percentage_laid_off,`date`, stage, country, funds_raised_millions
			) AS row_num
	FROM 
		project1.layoffs_2;
        
select *
from project1.layoffs_3
where row_num > 1;


delete
from project1.layoffs_3
where row_num >1;


-- standardize data

select company,trim(company)
from layoffs_3;

update layoffs_3
set company = trim(company);

select distinct(industry)
from layoffs_3
order by 1;

update layoffs_3
set industry ='Crypto'
where industry In ('Cryptocurrency','Crypto Currency');


select *
from layoffs_3
where industry is null
or industry = '';

select *
from layoffs_3
where company like 'Airbnb';

update layoffs_3
set industry = 'null'
where industry = '';

select *
from layoffs_3
where industry = 'null' or '';

select t1.industry,t2.industry
from layoffs_3 t1
join layoffs_3 t2
on t1.company = t2.company
where t1.industry = 'null' or ''
and t2.industry is not null or 'null';

update layoffs_3 t1
join layoffs_3 t2
on t1.company = t2.company
and t1.location = t2.location
SET t1.industry = t2.industry
where t1.industry = 'null'
and t2.industry <> 'null';

alter table layoffs_3
drop column row_num;

select date,str_to_date(date,'%m/%d/%Y')
from layoffs_3;

update layoffs_3
set date = str_to_date(date,'%m/%d/%Y');

select distinct(country)
from layoffs_3
order by 1;

alter table layoffs_3
modify column `date` DATE;


update layoffs_3
set country = 'United States'
where country IN ('United States.');

select *
from layoffs_3;







































    
































