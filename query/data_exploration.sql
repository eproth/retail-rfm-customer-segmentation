SELECT *
FROM online_retail_ii
LIMIT 5;

-- EXPLORE THE DATA

-- Total rows
SELECT COUNT(*)
FROM online_retail_ii;
/* Total rows: 1,067,371 in the data imported */

-- Earliest and lastest invoice
SELECT MIN(InvoiceDate) AS Earliest_invoice,
		MAX(InvoiceDate) AS Lastest_invoice
FROM online_retail_ii;
/* Earliest Invoice: 2009-12-01 07:45:00
Latest Invoice: 2011-12-09 12:50:00 */

-- Rows with missing CustomerID
SELECT *
FROM online_retail_ii
WHERE "Customer ID" IS NULL;
/* No missing customer */

-- Check for quantity and price below or equal to 0
SELECT *
FROM online_retail_ii
WHERE Quantity <= 0 OR Price <= 0;
/* There are many rows that include quantity and price that are lower or equal to 0 */

-- Duplicate Row
SELECT Invoice, StockCode, Description, Quantity,
       InvoiceDate, Price, "Customer ID", Country,
       COUNT(*) AS copies
FROM online_retail_ii
GROUP BY Invoice, StockCode, Description, Quantity,
       InvoiceDate, Price, "Customer ID", Country
HAVING COUNT(*) > 1
ORDER BY copies DESC;
/* There are many duplicate rows in the result, ranging from 2-20 copies */

-- StockCode don't start with 5 digits, to spot non-products
SELECT StockCode,
       MIN(Description) AS Example_description,
       COUNT(*) AS row_count
FROM online_retail_ii
WHERE StockCode NOT GLOB '[0-9][0-9][0-9][0-9][0-9]*'
GROUP BY StockCode
ORDER BY row_count DESC;
/* There are StockCode without the 5 digits, including postage, manual, carriage, testing, bank charge, and more. */

-- Missing value
SELECT
  SUM(Invoice IS NULL OR TRIM(Invoice) = '') AS Invoice,
  SUM(StockCode IS NULL OR TRIM(stockcode) = '') AS StockCode,
  SUM(Description IS NULL OR TRIM(Description) = '') AS Description,
  SUM(Quantity IS NULL) AS Quantity,
  SUM(InvoiceDate IS NULL) AS InvoiceDate,
  SUM(Price IS NULL) AS Price,
  SUM("Customer ID" IS NULL OR TRIM("Customer ID") = '') AS CustomerID,
  SUM(Country IS NULL OR TRIM(Country) = '') AS Country
FROM online_retail_ii;
/* There are many missing values in CustomerID and Descrption */

-- Invoice with C or c
SELECT *
FROM online_retail_ii
WHERE Invoice LIKE 'C%' OR Invoice LIKE 'c%';