USE AdventureWorks2025

SELECT * FROM Sales.SalesOrderDetail
SELECT * FROM Sales.SalesOrderHeader 
SELECT * FROM Sales.SalesTerritory


SELECT
    st.Name AS RegionName,
    SUM(sod.LineTotal) AS TotalSales,
    COUNT(DISTINCT soh.CustomerID) AS UniqueCustomers
FROM Sales.SalesOrderDetail sod
INNER JOIN Sales.SalesOrderHeader soh
    ON sod.SalesOrderID = soh.SalesOrderID
INNER JOIN Sales.SalesTerritory st
    ON soh.TerritoryID = st.TerritoryID
GROUP BY
    st.Name
ORDER BY
    TotalSales DESC;
