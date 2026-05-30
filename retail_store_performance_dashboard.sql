-- =====================================================
-- RETAIL STORE PERFORMANCE DASHBOARD
-- SQL FILE: retail_store_performance_dashboard.sql
-- DATABASE: retail_store_db
-- =====================================================

DROP DATABASE IF EXISTS retail_store_db;
CREATE DATABASE retail_store_db;
USE retail_store_db;

-- =====================================================
-- 1. CREATE TABLES
-- ====================================================

CREATE TABLE customers (
    CustomerID VARCHAR(20),
    FirstName VARCHAR(100),
    LastName VARCHAR(100),
    Gender VARCHAR(20),
    BirthDate VARCHAR(50),
    City VARCHAR(100),
    JoinDate VARCHAR(50)
);

CREATE TABLE products (
    ProductID VARCHAR(20) PRIMARY KEY,
    ProductName VARCHAR(150),
    Category VARCHAR(100),
    SubCategory VARCHAR(100),
    UnitPrice DECIMAL(10,2),
    CostPrice DECIMAL(10,2)
);

CREATE TABLE stores (
    StoreID VARCHAR(20) PRIMARY KEY,
    StoreName VARCHAR(150),
    City VARCHAR(100),
    Region VARCHAR(100)
);

ALTER TABLE customers
ADD PRIMARY KEY (CustomerID); 

CREATE TABLE transactions (
    TransactionID VARCHAR(20) PRIMARY KEY,
    Date DATE,
    CustomerID VARCHAR(20),
    ProductID VARCHAR(20),
    StoreID VARCHAR(20),
    Quantity INT,
    Discount DECIMAL(5,2),
    PaymentMethod VARCHAR(50),
    FOREIGN KEY (CustomerID) REFERENCES customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES products(ProductID),
    FOREIGN KEY (StoreID) REFERENCES stores(StoreID)
);

-- =====================================================
-- 2. CHECK IMPORTED DATA
-- Import Excel sheets into these tables first using MySQL import wizard
-- =====================================================

SELECT * FROM customers LIMIT 10;
SELECT * FROM products LIMIT 10;
SELECT * FROM stores LIMIT 10;
SELECT * FROM transactions LIMIT 10;

-- =====================================================
-- 3. CREATE MAIN DASHBOARD VIEW
-- This is the table you will connect to Power BI
-- =====================================================

CREATE OR REPLACE VIEW retail_dashboard_view AS
SELECT
    t.TransactionID,
    t.Date,

    YEAR(t.Date) AS SalesYear,
    MONTH(t.Date) AS SalesMonthNo,
    MONTHNAME(t.Date) AS SalesMonth,
    DATE_FORMAT(t.Date, '%Y-%m') AS YearMonth,

    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    c.Gender,
    c.City AS CustomerCity,
    c.JoinDate,

    p.ProductID,
    p.ProductName,
    p.Category,
    p.SubCategory,

    s.StoreID,
    s.StoreName,
    s.City AS StoreCity,
    s.Region,

    t.Quantity,
    p.UnitPrice,
    p.CostPrice,
    t.Discount,
    t.PaymentMethod,

    ROUND(t.Quantity * p.UnitPrice, 2) AS GrossRevenue,
    ROUND((t.Quantity * p.UnitPrice) * t.Discount, 2) AS DiscountAmount,
    ROUND((t.Quantity * p.UnitPrice) - ((t.Quantity * p.UnitPrice) * t.Discount), 2) AS NetRevenue,
    ROUND(t.Quantity * p.CostPrice, 2) AS TotalCost,
    ROUND(((t.Quantity * p.UnitPrice) - ((t.Quantity * p.UnitPrice) * t.Discount)) - (t.Quantity * p.CostPrice), 2) AS Profit,

    ROUND(
        ((((t.Quantity * p.UnitPrice) - ((t.Quantity * p.UnitPrice) * t.Discount)) - (t.Quantity * p.CostPrice))
        / NULLIF(((t.Quantity * p.UnitPrice) - ((t.Quantity * p.UnitPrice) * t.Discount)), 0)) * 100, 2
    ) AS ProfitMargin

FROM transactions t
LEFT JOIN customers c ON t.CustomerID = c.CustomerID
LEFT JOIN products p ON t.ProductID = p.ProductID
LEFT JOIN stores s ON t.StoreID = s.StoreID;

-- =====================================================
-- 4. TEST DASHBOARD VIEW
-- =====================================================

SELECT * FROM retail_dashboard_view LIMIT 20;

-- =====================================================
-- 5. KPI SUMMARY VIEW
-- Use this for Power BI cards
-- =====================================================

CREATE OR REPLACE VIEW retail_kpi_summary AS
SELECT
    ROUND(SUM(NetRevenue), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    ROUND(AVG(ProfitMargin), 2) AS AverageProfitMargin,
    SUM(Quantity) AS TotalQuantitySold,
    COUNT(DISTINCT TransactionID) AS TotalTransactions,
    COUNT(DISTINCT CustomerID) AS TotalCustomers,
    COUNT(DISTINCT ProductID) AS ProductsSold,
    ROUND(SUM(NetRevenue) / COUNT(DISTINCT TransactionID), 2) AS AverageOrderValue
FROM retail_dashboard_view;

SELECT * FROM retail_kpi_summary;

-- =====================================================
-- 6. MONTHLY SALES TREND VIEW
-- =====================================================

CREATE OR REPLACE VIEW monthly_sales_trend AS
SELECT
    YearMonth,
    SalesYear,
    SalesMonthNo,
    SalesMonth,
    ROUND(SUM(NetRevenue), 2) AS MonthlyRevenue,
    ROUND(SUM(Profit), 2) AS MonthlyProfit,
    SUM(Quantity) AS MonthlyQuantitySold,
    COUNT(DISTINCT TransactionID) AS MonthlyTransactions
FROM retail_dashboard_view
GROUP BY YearMonth, SalesYear, SalesMonthNo, SalesMonth
ORDER BY SalesYear, SalesMonthNo;

SELECT * FROM monthly_sales_trend;

-- =====================================================
-- 7. STORE PERFORMANCE VIEW
-- =====================================================

CREATE OR REPLACE VIEW store_performance AS
SELECT
    StoreID,
    StoreName,
    StoreCity,
    Region,
    ROUND(SUM(NetRevenue), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    ROUND(AVG(ProfitMargin), 2) AS ProfitMargin,
    SUM(Quantity) AS QuantitySold,
    COUNT(DISTINCT TransactionID) AS Transactions,
    COUNT(DISTINCT CustomerID) AS CustomersServed
FROM retail_dashboard_view
GROUP BY StoreID, StoreName, StoreCity, Region
ORDER BY TotalRevenue DESC;

SELECT * FROM store_performance;

-- =====================================================
-- 8. CATEGORY PERFORMANCE VIEW
-- =====================================================

CREATE OR REPLACE VIEW category_performance AS
SELECT
    Category,
    SubCategory,
    ROUND(SUM(NetRevenue), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    ROUND(AVG(ProfitMargin), 2) AS ProfitMargin,
    SUM(Quantity) AS QuantitySold,
    COUNT(DISTINCT TransactionID) AS Transactions
FROM retail_dashboard_view
GROUP BY Category, SubCategory
ORDER BY TotalRevenue DESC;

SELECT * FROM category_performance;

-- =====================================================
-- 9. TOP PRODUCTS VIEW
-- =====================================================

CREATE OR REPLACE VIEW top_products AS
SELECT
    ProductID,
    ProductName,
    Category,
    SubCategory,
    ROUND(SUM(NetRevenue), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    SUM(Quantity) AS QuantitySold,
    COUNT(DISTINCT TransactionID) AS Transactions
FROM retail_dashboard_view
GROUP BY ProductID, ProductName, Category, SubCategory
ORDER BY TotalRevenue DESC;

SELECT * FROM top_products LIMIT 10;

-- =====================================================
-- 10. PAYMENT METHOD PERFORMANCE VIEW
-- =====================================================

CREATE OR REPLACE VIEW payment_method_performance AS
SELECT
    PaymentMethod,
    COUNT(DISTINCT TransactionID) AS Transactions,
    ROUND(SUM(NetRevenue), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    SUM(Quantity) AS QuantitySold
FROM retail_dashboard_view
GROUP BY PaymentMethod
ORDER BY TotalRevenue DESC;

SELECT * FROM payment_method_performance;

-- =====================================================
-- 11. CUSTOMER PERFORMANCE VIEW
-- =====================================================

CREATE OR REPLACE VIEW customer_performance AS
SELECT
    CustomerID,
    CustomerName,
    Gender,
    CustomerCity,
    COUNT(DISTINCT TransactionID) AS Transactions,
    SUM(Quantity) AS QuantityBought,
    ROUND(SUM(NetRevenue), 2) AS CustomerRevenue,
    ROUND(SUM(Profit), 2) AS CustomerProfit
FROM retail_dashboard_view
GROUP BY CustomerID, CustomerName, Gender, CustomerCity
ORDER BY CustomerRevenue DESC;

SELECT * FROM customer_performance LIMIT 10;

-- =====================================================
-- 12. FINAL POWER BI TABLE
-- Connect Power BI to this view:
-- retail_dashboard_view
-- =====================================================

SELECT * FROM retail_dashboard_view;