-- Data Cleaning

-- Duplicate dirty_cafe_sales 

CREATE TABLE dirty_cafe_sales2
LIKE dirty_cafe_sales;

SELECT *
FROM dirty_cafe_sales2;

INSERT INTO dirty_cafe_sales2
SELECT *
FROM dirty_cafe_sales;