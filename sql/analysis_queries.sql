-- Superstore Sales & Profit Leakage Analysis
-- PostgreSQL: table creation, data loading and analysis queries.

CREATE TABLE "Superstore" (
    "Row ID" INT PRIMARY KEY,
    "Order ID" VARCHAR(25) NOT NULL,
    "Order Date" DATE NOT NULL,
    "Ship Date" DATE NOT NULL,
    "Ship Mode" VARCHAR(25),
    "Customer ID" VARCHAR(25),
    "Customer Name" VARCHAR(100),
    "Segment" VARCHAR(50),
    "Country" VARCHAR(50),
    "City" VARCHAR(50),
    "State" VARCHAR(50),
    "Postal Code" VARCHAR(10),
    "Region" VARCHAR(25),
    "Product ID" VARCHAR(25),
    "Category" VARCHAR(50),
    "Sub-Category" VARCHAR(50),
    "Product Name" VARCHAR(255),
    "Sales" NUMERIC(12, 4),
    "Quantity" INT,
    "Discount" NUMERIC(4, 2),
    "Profit" NUMERIC(12, 4)
);

-- Load the CSV (adjust the path to your local copy of data/Superstore.csv).
SET DateStyle = 'ISO, DMY';
COPY public."Superstore"("Row ID", "Order ID", "Order Date", "Ship Date", "Ship Mode", "Customer ID", "Customer Name", "Segment", "Country", "City", "State", "Postal Code", "Region", "Product ID", "Category", "Sub-Category", "Product Name", "Sales", "Quantity", "Discount", "Profit")
FROM 'data/Superstore.csv'
WITH (FORMAT csv, DELIMITER ',', HEADER, QUOTE '"', ENCODING 'WIN1252');

-- Q1: Which season has more sales?
SELECT
    CASE
        WHEN EXTRACT(MONTH FROM "Order Date") IN (12, 1, 2) THEN 'Winter'
        WHEN EXTRACT(MONTH FROM "Order Date") IN (3, 4, 5) THEN 'Spring'
        WHEN EXTRACT(MONTH FROM "Order Date") IN (6, 7, 8) THEN 'Summer'
        ELSE 'Autumn'
    END AS "Season",
    SUM("Sales") AS "Total_Sales"
FROM "Superstore"
GROUP BY "Season"
ORDER BY "Total_Sales" DESC;

-- Q2: Which region, state, or city has fewer consumers?
SELECT
    "Region",
    "State",
    "City",
    COUNT("Customer ID") AS "Total_Consumers"
FROM "Superstore"
GROUP BY "Region", "State", "City"
ORDER BY "Total_Consumers" ASC;

-- Q3: Which ship mode is used the most?
SELECT
    "Ship Mode",
    COUNT(*) AS "Total_Orders"
FROM "Superstore"
GROUP BY "Ship Mode"
ORDER BY "Total_Orders" DESC;

-- Q4: What is the impact of discounts on sales and profit?
SELECT
    "Discount",
    AVG("Sales") AS "Average_Sales",
    AVG("Profit") AS "Average_Profit"
FROM "Superstore"
GROUP BY "Discount"
ORDER BY "Discount" ASC;

-- Q5: Which category and sub-category of products sell the most and the least?
SELECT
    "Category",
    "Sub-Category",
    SUM("Sales") AS "Total_Sales"
FROM "Superstore"
GROUP BY "Category", "Sub-Category"
ORDER BY "Total_Sales" DESC;

-- Q6: How does the unit price affect the quantity demanded and overall sales?
SELECT
    "Sales" / "Quantity" AS "Unit_Price",
    AVG("Quantity") AS "Average_QD",
    AVG("Sales") AS "Average_Sales"
FROM "Superstore"
GROUP BY "Unit_Price"
ORDER BY "Unit_Price" DESC;

-- Q7: What type of customer segment do we have the most?
SELECT
    "Segment",
    COUNT("Customer ID") AS "Total_Customers"
FROM "Superstore"
GROUP BY "Segment"
ORDER BY "Total_Customers" DESC;
