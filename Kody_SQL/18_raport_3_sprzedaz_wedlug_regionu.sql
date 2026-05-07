SELECT
    t.Country,
    t.Region,
    SUM(f.OrderQuantity) AS LiczbaSprzedanychSztuk,
    SUM(f.SalesAmount) AS WartoscSprzedazy,
    SUM(f.TotalProductCost) AS KosztProduktow,
    SUM(f.SalesAmount - f.TotalProductCost) AS Marza
FROM fact_sales f
JOIN dim_territory t
    ON f.SalesTerritoryKey = t.SalesTerritoryKey
GROUP BY
    t.Country,
    t.Region
ORDER BY
    WartoscSprzedazy DESC;