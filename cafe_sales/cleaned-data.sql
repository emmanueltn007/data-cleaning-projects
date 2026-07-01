-- Data Cleaning

-- Duplicate dirty_cafe_sales 

CREATE TABLE cafe_sales_staging
LIKE dirty_cafe_sales;

INSERT INTO cafe_sales_staging
SELECT *
FROM dirty_cafe_sales;

-- Alteration of Column Names
ALTER TABLE cafe_sales_staging
RENAME COLUMN `Transaction ID` TO transaction_id;

ALTER TABLE cafe_sales_staging
RENAME COLUMN Item TO item;

ALTER TABLE cafe_sales_staging
RENAME COLUMN Quantity TO quantity;

ALTER TABLE cafe_sales_staging
RENAME COLUMN `Price Per Unit` TO price_per_unit;

ALTER TABLE cafe_sales_staging
RENAME COLUMN `Total Spent` TO total_spent;

ALTER TABLE cafe_sales_staging
RENAME COLUMN `Payment Method` TO payment_method;

ALTER TABLE cafe_sales_staging
RENAME COLUMN Location TO location;

ALTER TABLE cafe_sales_staging
RENAME COLUMN `Transaction Date` TO transaction_date;

-- Identifying & Removing Duplicates In Data

SELECT transaction_id, COUNT(*) 
FROM cafe_sales_staging
GROUP BY transaction_id
HAVING COUNT(*) > 1;

-- NULL & Blank Values

UPDATE cafe_sales_staging
SET item = 'UNKNOWN'
WHERE item = '' OR item = 'ERROR' OR item IS NULL;

UPDATE cafe_sales_staging
SET total_spent = Quantity * price_per_unit
WHERE total_spent = '' 
OR total_spent = 'UNKNOWN' 
OR total_spent = 'ERROR'
OR total_spent IS NULL;

UPDATE cafe_sales_staging 
SET 
    total_spent = ROUND(total_spent, 2);

UPDATE cafe_sales_staging
SET payment_method = 'UNKNOWN'
WHERE payment_method = '' OR payment_method IS NULL OR payment_method = 'ERROR';

UPDATE cafe_sales_staging 
SET 
    location = 'UNKNOWN'
WHERE
    location = '' OR location IS NULL
        OR location = 'ERROR';
        
UPDATE cafe_sales_staging
SET transaction_date = NULL
WHERE transaction_date = 'UNKNOWN' OR transaction_date = '' OR transaction_date = 'ERROR';


SELECT 
    *
FROM
    cafe_sales_staging;







