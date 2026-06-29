-- Data Cleaning

-- Duplicate dirty_cafe_sales 

CREATE TABLE cafe_sales_staging
LIKE dirty_cafe_sales;

SELECT *
FROM cafe_sales_staging;

INSERT INTO cafe_sales_staging
SELECT *
FROM dirty_cafe_sales;

-- Identifying & Removing Duplicates In Data








