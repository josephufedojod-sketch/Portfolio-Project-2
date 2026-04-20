--Data Cleaning 

SELECT *
FROM dbo.layoffs;

-- 1.Remove duplicates
-- 2.Stadardize date format
-- 3.Null values or blank values
-- 4.Remove any irrelevant columns (if any)

SELECT *
INTO dbo.layoffs_staging
FROM dbo.layoffs;

SELECT *
FROM dbo.layoffs_staging;

SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company, industry,total_laid_off,percentage_laid_off ORDER BY date) AS row_num
FROM dbo.layoffs_staging;

With duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company,location,
stage,funds_raised_millions,
industry,total_laid_off,
percentage_laid_off ORDER BY date) AS row_num
FROM dbo.layoffs_staging
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;


SELECT *
FROM layoffs_staging
WHERE company = 'Casper';

With duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY company,location,
stage,funds_raised_millions,
industry,total_laid_off,
percentage_laid_off ORDER BY date) AS row_num
FROM dbo.layoffs_staging
)
DELETE
FROM duplicate_cte
WHERE row_num >1

SELECT *,
       ROW_NUMBER() OVER (
           PARTITION BY company, industry, total_laid_off, percentage_laid_off, date
           ORDER BY date
       ) AS row_num
INTO dbo.layoffs_staging2
FROM dbo.layoffs_staging;

DELETE
FROM dbo.layoffs_staging2
WHERE row_num > 1;

SELECT *
FROM dbo.layoffs_staging2
WHERE row_num > 1;

SELECT *
FROM dbo.layoffs_staging2


-- Stardardizing date format

SELECT company, TRIM(company)
FROM dbo.layoffs_staging2;

UPDATE dbo.layoffs_staging2
SET company = TRIM(company);


SELECT DISTINCT industry
FROM dbo.layoffs_staging2


UPDATE dbo.layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'crypto%' ;

SELECT DISTINCT country,TRIM(TRAILING '.' FROM country)
FROM dbo.layoffs_staging2
ORDER BY 1

UPDATE dbo.layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';

SELECT date,
       CONVERT(date, date, 101) AS converted_date
FROM dbo.layoffs_staging2;   

UPDATE dbo.layoffs_staging2
SET date = CONVERT(date, date, 101)

SELECT date
FROM dbo.layoffs_staging2;

ALTER TABLE dbo.layoffs_staging2
ALTER COLUMN date DATE;

SELECT *
FROM dbo.layoffs_staging2
WHERE total_laid_off IS NULL
   OR percentage_laid_off IS NULL;

   SELECT DISTINCT industry
   FROM dbo.layoffs_staging2
   WHERE industry IS NULL
   OR industry = '';

   SELECT * 
   FROM dbo.layoffs_staging2
   WHERE company like 'Bally%';

   SELECT t1.industry, t2.industry
   FROM dbo.layoffs_staging2 t1
   join dbo.layoffs_staging t2
   on t1.company = t2.company
   and t1.location = t2.location
   WHERE (t1.industry IS NULL or t1.industry = '')
   AND t2.industry IS NOT NULL;

   UPDATE t1
SET t1.industry = t2.industry
FROM dbo.layoffs_staging2 t1
JOIN dbo.layoffs_staging t2
    ON t1.company = t2.company
WHERE (t1.industry IS NULL OR t1.industry = '')
  AND t2.industry IS NOT NULL;

  UPDATE dbo.layoffs_staging2
  set industry = null
  where industry = '';

  SELECT *
  FROM dbo.layoffs_staging2

  SELECT *
  FROM dbo.layoffs_staging2
  WHERE total_laid_off is null
  and percentage_laid_off is null;

  DELETE
  FROM dbo.layoffs_staging2
  WHERE total_laid_off is null
  and percentage_laid_off is null;

  ALTER TABLE dbo.layoffs_staging2
  DROP COLUMN row_num;

  SELECT *
  FROM dbo.layoffs_staging2