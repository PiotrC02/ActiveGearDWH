SELECT
    SUM(CASE WHEN ProductKey IS NULL THEN 1 ELSE 0 END) AS BrakProductKey,
    SUM(CASE WHEN CustomerKey IS NULL THEN 1 ELSE 0 END) AS BrakCustomerKey,
    SUM(CASE WHEN SalesTerritoryKey IS NULL THEN 1 ELSE 0 END) AS BrakSalesTerritoryKey,
    SUM(CASE WHEN OrderDate IS NULL THEN 1 ELSE 0 END) AS BrakOrderDate,
    SUM(CASE WHEN SalesOrderNumber IS NULL THEN 1 ELSE 0 END) AS BrakSalesOrderNumber,
    SUM(CASE WHEN SalesOrderLineNumber IS NULL THEN 1 ELSE 0 END) AS BrakSalesOrderLineNumber,
    SUM(CASE WHEN OrderQuantity IS NULL THEN 1 ELSE 0 END) AS BrakOrderQuantity,
    SUM(CASE WHEN SalesAmount IS NULL THEN 1 ELSE 0 END) AS BrakSalesAmount
FROM fact_sales;