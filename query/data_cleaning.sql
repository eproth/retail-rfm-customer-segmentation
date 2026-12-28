-- ===== CLEANING THE DATA =====

-- create a new one to avoid altering the original data
DROP VIEW IF EXISTS retail_clean;

CREATE VIEW retail_clean AS
SELECT DISTINCT                                  -- drop duplicates
       Invoice AS invoice,
       StockCode AS stockCode,
       TRIM(Description) AS description,         -- remove extra spaces
       Quantity AS quantity,
       datetime(InvoiceDate) AS invoiceDate,
       Price AS price,
       CAST("Customer ID" AS INTEGER) AS customerId,
       Country AS country
FROM online_retail_ii
WHERE TRIM("Customer ID") <> ''                  -- has a customer
  AND Invoice NOT LIKE 'C%'                      -- not cancelled
  AND Quantity > 0
  AND Price > 0                                  -- no zero prices
  AND StockCode GLOB '[0-9][0-9][0-9][0-9][0-9]*' -- products only
  AND Quantity NOT IN (74215, 80995);  -- cancelled orders
  
-- Check
SELECT *
FROM retail_clean
LIMIT 10;

SELECT COUNT(*)
FROM retail_clean;
/*Total row: 776,577 left after cleeaning */