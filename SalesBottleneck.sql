create database practical_exam;
use practical_exam;

SELECT 
    DATE_FORMAT(Date, '%Y-%m') AS Month,
    Region,
    SUM(TotalAmount) AS MonthlySales
FROM RegionalSales2025
WHERE OrderStatus = 'Completed'
GROUP BY DATE_FORMAT(Date, '%Y-%m'), Region
ORDER BY Month, Region;

SELECT 
    Region,
    ROUND(100.0 * SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 2) AS Cancelled_Percentage,
    ROUND(100.0 * SUM(CASE WHEN OrderStatus = 'Returned' THEN 1 ELSE 0 END) / COUNT(*), 2) AS Returned_Percentage
FROM RegionalSales2025
GROUP BY Region;

SELECT 
    Region,
    ProductName,
    SUM(TotalAmount) AS RevenueLoss
FROM RegionalSales2025
WHERE OrderStatus IN ('Cancelled', 'Returned')
GROUP BY Region, ProductName
ORDER BY RevenueLoss DESC
LIMIT 3;

SELECT 
    Category,
    ROUND(AVG(TotalAmount), 2) AS AvgOrderValue
FROM RegionalSales2025
WHERE OrderStatus = 'Completed'
GROUP BY Category
ORDER BY AvgOrderValue DESC;

SELECT 
    SalesAgent,
    SUM(TotalAmount) AS CompletedRevenue
FROM RegionalSales2025
WHERE OrderStatus = 'Completed'
GROUP BY SalesAgent
ORDER BY CompletedRevenue DESC
LIMIT 5;

SELECT 
    Category,
    SUM(TotalAmount) AS CategorySales,
    ROUND(100.0 * SUM(TotalAmount) / 
        (SELECT SUM(TotalAmount) FROM RegionalSales2025 WHERE OrderStatus='Completed'), 2
    ) AS Contribution_Percentage
FROM RegionalSales2025
WHERE OrderStatus = 'Completed'
GROUP BY Category
ORDER BY CategorySales DESC;

SELECT 
    CustomerID,
    COUNT(*) AS ReturnCount
FROM RegionalSales2025
WHERE OrderStatus = 'Returned'
GROUP BY CustomerID
HAVING COUNT(*) >= 3
ORDER BY ReturnCount DESC;



