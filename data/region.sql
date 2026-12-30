
USE AdventureWorks2025

SELECT * FROM Sales.SalesOrderDetail

SELECT
    st.Name AS RegionName,
    COUNT(*) AS OrderLineCount,
    COUNT(DISTINCT soh.CustomerID) AS UniqueCustomerCount
FROM Sales.SalesOrderDetail AS sod
INNER JOIN Sales.SalesOrderHeader AS soh
    ON sod.SalesOrderID = soh.SalesOrderID
INNER JOIN Sales.SalesTerritory AS st
    ON soh.TerritoryID = st.TerritoryID
WHERE st.Name = 'Canada'
GROUP BY st.Name;