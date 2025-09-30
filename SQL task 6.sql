create database sales;
use sales;
select * from online_sales_data;

ALTER TABLE online_sales_data ADD COLUMN new_trans_date DATE;

UPDATE online_sales_data
SET new_trans_date = STR_TO_DATE(Trans_Date, '%Y-%m-%d');

SET SQL_SAFE_UPDATES = 0;

UPDATE online_sales_data
SET Trans_Date = STR_TO_DATE(Trans_Date, '%d-%m-%Y')
WHERE Transaction_ID > 0;

SELECT 
    EXTRACT(YEAR FROM new_trans_date) AS Year_Date,
    EXTRACT(MONTH FROM new_trans_date) AS Month_Date,
    SUM(Total_Revenue) AS Total_Revenue,
    COUNT(DISTINCT Transaction_ID) AS Volume
FROM online_sales_data
GROUP BY EXTRACT(YEAR FROM new_trans_date), EXTRACT(MONTH FROM new_trans_date)
ORDER BY Year_Date, Month_Date
LIMIT 12;   --