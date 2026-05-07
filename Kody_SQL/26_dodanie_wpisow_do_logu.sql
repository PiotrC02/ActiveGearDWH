INSERT INTO etl_log (
    ProcessName,
    LogTime,
    TableName,
    RowsCount,
    Status,
    Description
)
SELECT
    'Load dim_product',
    GETDATE(),
    'dim_product',
    COUNT(*),
    'SUCCESS',
    'Załadowano dane do wymiaru produktu'
FROM dim_product;

INSERT INTO etl_log (
    ProcessName,
    LogTime,
    TableName,
    RowsCount,
    Status,
    Description
)
SELECT
    'Load dim_customer',
    GETDATE(),
    'dim_customer',
    COUNT(*),
    'SUCCESS',
    'Załadowano dane do wymiaru klienta'
FROM dim_customer;

INSERT INTO etl_log (
    ProcessName,
    LogTime,
    TableName,
    RowsCount,
    Status,
    Description
)
SELECT
    'Load dim_territory',
    GETDATE(),
    'dim_territory',
    COUNT(*),
    'SUCCESS',
    'Załadowano dane do wymiaru regionu sprzedaży'
FROM dim_territory;

INSERT INTO etl_log (
    ProcessName,
    LogTime,
    TableName,
    RowsCount,
    Status,
    Description
)
SELECT
    'Load dim_date',
    GETDATE(),
    'dim_date',
    COUNT(*),
    'SUCCESS',
    'Załadowano dane do wymiaru daty'
FROM dim_date;

INSERT INTO etl_log (
    ProcessName,
    LogTime,
    TableName,
    RowsCount,
    Status,
    Description
)
SELECT
    'Load fact_sales',
    GETDATE(),
    'fact_sales',
    COUNT(*),
    'SUCCESS',
    'Załadowano dane do tabeli faktów sprzedaży'
FROM fact_sales;

--SELECT *
--FROM etl_log
--ORDER BY LogID;