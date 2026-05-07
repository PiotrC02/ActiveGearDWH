SELECT DISTINCT
    TRY_CONVERT(date, OrderDate) AS FullDate,
    YEAR(TRY_CONVERT(date, OrderDate)) AS [Year],
    MONTH(TRY_CONVERT(date, OrderDate)) AS [Month],
    DATEPART(QUARTER, TRY_CONVERT(date, OrderDate)) AS [Quarter]
INTO dim_date
FROM staging_sales
WHERE TRY_CONVERT(date, OrderDate) IS NOT NULL;

--SELECT TOP 10 * FROM dim_date;