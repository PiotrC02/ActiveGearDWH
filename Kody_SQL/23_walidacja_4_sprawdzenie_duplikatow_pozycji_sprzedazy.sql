SELECT
    SalesOrderNumber,
    SalesOrderLineNumber,
    COUNT(*) AS LiczbaWystapien
FROM fact_sales
GROUP BY
    SalesOrderNumber,
    SalesOrderLineNumber
HAVING COUNT(*) > 1;