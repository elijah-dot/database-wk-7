-- Question 1: Achieving 1NF (First Normal Form)
-- Transform ProductDetail so each row has a single product per order

SELECT 
    OrderID,
    CustomerName,
    TRIM(product) AS Product
FROM ProductDetail,
JSON_TABLE(
    CONCAT('["', REPLACE(Products, ',', '","'), '"]'),
    "$[*]" COLUMNS (product VARCHAR(100) PATH "$")
) AS products_split;


-- Question 2: Achieving 2NF (Second Normal Form)
-- Remove partial dependency by splitting into Orders and OrderDetails tables

-- Create Orders table with unique OrderID and CustomerName
CREATE TABLE Orders AS
SELECT DISTINCT OrderID, CustomerName
FROM OrderDetails;

-- Create normalized OrderDetails table without CustomerName
CREATE TABLE OrderDetails_Normalized AS
SELECT OrderID, Product, Quantity
FROM OrderDetails;