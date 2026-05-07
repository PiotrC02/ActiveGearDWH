SELECT DISTINCT
    SalesTerritoryKey,
    Region,
    Country,
    [Group]
INTO dim_territory
FROM staging_territories;

--SELECT TOP 10 * FROM dim_territory;