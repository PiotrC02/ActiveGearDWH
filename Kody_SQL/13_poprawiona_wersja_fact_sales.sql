SELECT
    ProductKey,
    CustomerKey,
    SalesTerritoryKey,
    TRY_CONVERT(date, OrderDate) AS OrderDate,
    TRY_CONVERT(date, ShipDate) AS ShipDate,
    SalesOrderNumber,
    TRY_CONVERT(int, SalesOrderLineNumber) AS SalesOrderLineNumber,
    TRY_CONVERT(int, OrderQuantity) AS OrderQuantity,
    TRY_CONVERT(decimal(18,2), REPLACE(REPLACE(UnitPrice, ' ', ''), ',', '.')) AS UnitPrice,
    TRY_CONVERT(decimal(18,2), REPLACE(REPLACE(TotalProductCost, ' ', ''), ',', '.')) AS TotalProductCost,
    TRY_CONVERT(decimal(18,2), REPLACE(REPLACE(SalesAmount, ' ', ''), ',', '.')) AS SalesAmount,
    TRY_CONVERT(decimal(18,2), REPLACE(REPLACE(TaxAmt, ' ', ''), ',', '.')) AS TaxAmt
INTO fact_sales
FROM staging_sales
WHERE TRY_CONVERT(date, OrderDate) IS NOT NULL;

--SELECT TOP 10 * FROM fact_sales;
