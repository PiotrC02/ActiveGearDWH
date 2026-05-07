DECLARE @LiczbaPrzed INT;
DECLARE @LiczbaPo INT;
DECLARE @LiczbaDodanych INT;

SELECT @LiczbaPrzed = COUNT(*)
FROM fact_sales;

INSERT INTO fact_sales (
    ProductKey,
    CustomerKey,
    SalesTerritoryKey,
    OrderDate,
    ShipDate,
    SalesOrderNumber,
    SalesOrderLineNumber,
    OrderQuantity,
    UnitPrice,
    TotalProductCost,
    SalesAmount,
    TaxAmt
)
SELECT
    s.ProductKey,
    s.CustomerKey,
    s.SalesTerritoryKey,
    TRY_CONVERT(date, s.OrderDate) AS OrderDate,
    TRY_CONVERT(date, s.ShipDate) AS ShipDate,
    s.SalesOrderNumber,
    TRY_CONVERT(int, s.SalesOrderLineNumber) AS SalesOrderLineNumber,
    TRY_CONVERT(int, s.OrderQuantity) AS OrderQuantity,
    TRY_CONVERT(decimal(18,2), REPLACE(REPLACE(REPLACE(s.UnitPrice, NCHAR(160), ''), ' ', ''), ',', '.')) AS UnitPrice,
    TRY_CONVERT(decimal(18,2), REPLACE(REPLACE(REPLACE(s.TotalProductCost, NCHAR(160), ''), ' ', ''), ',', '.')) AS TotalProductCost,
    TRY_CONVERT(decimal(18,2), REPLACE(REPLACE(REPLACE(s.SalesAmount, NCHAR(160), ''), ' ', ''), ',', '.')) AS SalesAmount,
    TRY_CONVERT(decimal(18,2), REPLACE(REPLACE(REPLACE(s.TaxAmt, NCHAR(160), ''), ' ', ''), ',', '.')) AS TaxAmt
FROM staging_sales s
WHERE TRY_CONVERT(date, s.OrderDate) IS NOT NULL
AND NOT EXISTS (
    SELECT 1
    FROM fact_sales f
    WHERE f.SalesOrderNumber = s.SalesOrderNumber
      AND CAST(f.SalesOrderLineNumber AS nvarchar(50)) = s.SalesOrderLineNumber
);

SET @LiczbaDodanych = @@ROWCOUNT;

SELECT @LiczbaPo = COUNT(*)
FROM fact_sales;

SELECT
    @LiczbaPrzed AS LiczbaRekordowPrzedDelta,
    @LiczbaDodanych AS LiczbaNowoDodanychRekordow,
    @LiczbaPo AS LiczbaRekordowPoDelta;