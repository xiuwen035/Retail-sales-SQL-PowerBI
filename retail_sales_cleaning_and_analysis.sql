USE `portfolio1.0`;

-- 1. Data Integration: Merging the 6 country datasets into one master table
CREATE TABLE `sales data` AS
SELECT * FROM `sales canada`
UNION ALL
SELECT * FROM `sales china`
UNION ALL
SELECT * FROM `sales india`
UNION ALL
SELECT * FROM `sales nigeria`
UNION ALL
SELECT * FROM `sales uk`
UNION ALL
SELECT * FROM `sales us`;

-- 2. Data Cleaning: Checking for missing (NULL) values
SELECT * 
FROM `sales data`
WHERE `Country` IS NULL
   OR `Price Per Unit` IS NULL
   OR `Quantity Purchased` IS NULL
   OR `Cost Price` IS NULL
   OR `Discount Applied` IS NULL;

-- Imputing missing "Quantity Purchased" based on store verification
SET SQL_SAFE_UPDATES = 0;

UPDATE `sales data`
SET `Quantity Purchased` = 3
WHERE `Transaction ID` = '00a30472-89a0-4688-9d33-67ea8ccf7aea';

-- Imputing missing "Price Per Unit" using the dataset average
WITH avg_priceperunit AS (
    SELECT AVG(`Price Per Unit`) AS avg_price
    FROM `sales data`
    WHERE `Price Per Unit` IS NOT NULL
)
UPDATE `sales data`
JOIN avg_priceperunit
SET `Price Per Unit` = avg_priceperunit.avg_price
WHERE `Transaction ID` = '001898f7-b696-4356-91dc-8f2b73d09c63';

-- Standardizing "Date" column format from string to DATE type
UPDATE `sales data` 
SET `Date` = STR_TO_DATE(`Date`, '%m/%d/%Y');

ALTER TABLE `sales data` 
MODIFY `Date` DATE;

SET SQL_SAFE_UPDATES = 1;

-- Checking for duplicate Transaction IDs
SELECT `Transaction ID`, COUNT(*) AS duplicate_count
FROM `sales data`
GROUP BY `Transaction ID`
HAVING COUNT(*) > 1;

-- 3. Feature Engineering: Adding "Total Amount" and "Profit" calculated columns
SET SQL_SAFE_UPDATES = 0;

ALTER TABLE `sales data` 
ADD COLUMN `Total Amount` DECIMAL(10, 2),
ADD COLUMN `Profit` DECIMAL(10, 2);

UPDATE `sales data`
SET `Total Amount` = (`Price Per Unit` * `Quantity Purchased`) - `Discount Applied`;

UPDATE `sales data`
SET `Profit` = `Total Amount` - (`Cost Price` * `Quantity Purchased`);

SET SQL_SAFE_UPDATES = 1;

-- 4. Exploratory Business Analysis Queries

-- Q1: Weekly Sales Revenue & Profit by Country
SELECT 
    `Country`, 
    SUM(`Total Amount`) AS `Total Revenue`,
    SUM(`Profit`) AS `Total Profit`
FROM `sales data`
WHERE `Date` BETWEEN '2025-02-10' AND '2025-02-16'
GROUP BY `Country`
ORDER BY `Total Revenue` DESC;

-- Q2: Top 5 Best-Selling Products (H1 2025)
SELECT 
    `Product Name`, 
    SUM(`Quantity Purchased`) AS `Total Units Sold`
FROM `sales data`
WHERE `Date` BETWEEN '2025-01-01' AND '2025-06-30'
GROUP BY `Product Name`
ORDER BY `Total Units Sold` DESC
LIMIT 5;

-- Q3: Top 5 Best-Performing Sales Representatives (H1 2025)
SELECT 
    `Sales Representative`, 
    SUM(`Total Amount`) AS `Total Sales`
FROM `sales data`
WHERE `Date` BETWEEN '2025-01-01' AND '2025-06-30'
GROUP BY `Sales Representative`
ORDER BY `Total Sales` DESC
LIMIT 5;

-- Q4: Top 5 Store Locations by Sales & Profit (H1 2025)
SELECT 
    `Store Location`, 
    SUM(`Total Amount`) AS `Total Sales`,
    SUM(`Profit`) AS `Total Profit`
FROM `sales data`
WHERE `Date` BETWEEN '2025-01-01' AND '2025-06-30'
GROUP BY `Store Location`
ORDER BY `Total Sales` DESC
LIMIT 5;

-- Q5: Overall Descriptive Statistics for Sales & Profit (H1 2025)
SELECT 
    MIN(`Total Amount`) AS `Min Sales Value`,
    MAX(`Total Amount`) AS `Max Sales Value`,
    AVG(`Total Amount`) AS `Avg Sales Value`,
    SUM(`Total Amount`) AS `Total Sales Value`,
    MIN(`Profit`) AS `Min Profit`,
    MAX(`Profit`) AS `Max Profit`,
    AVG(`Profit`) AS `Avg Profit`,
    SUM(`Profit`) AS `Total Profit`
FROM `sales data`
WHERE `Date` BETWEEN '2025-01-01' AND '2025-06-30';


-- Insight 1: Store-Level Profit vs. Total Discounts
SELECT 
    `Store Location`, 
    `Country`,
    ROUND(SUM(`Profit`), 2) AS `Total Profit`,
    ROUND(SUM(`Discount Applied`), 2) AS `Total Discounts`
FROM `sales data`
GROUP BY `Store Location`, `Country`
ORDER BY `Total Profit` DESC;

-- Insight 2: Monthly Revenue Trend (Seasonal Peak)
SELECT 
    MONTH(`Date`) AS `Month_Num`,
    MONTHNAME(`Date`) AS `Month`,
    ROUND(SUM(`Total Amount`), 2) AS `Total Revenue`
FROM `sales data`
GROUP BY `Month_Num`, `Month`
ORDER BY `Total Revenue` DESC;

-- Insight 3: Day-of-Week Revenue Performance
SELECT 
    DAYNAME(`Date`) AS `Day of Week`,
    ROUND(SUM(`Total Amount`), 2) AS `Total Revenue`
FROM `sales data`
GROUP BY `Day of Week`
ORDER BY `Total Revenue` DESC;







