SELECT TOP 10
    p.ProductName,
    p.Category,
    p.SubCategory,
    SUM(f.OrderQuantity) AS LiczbaSprzedanychSztuk,
    SUM(f.SalesAmount) AS WartoscSprzedazy,
    SUM(f.TotalProductCost) AS KosztProduktow,
    SUM(f.SalesAmount - f.TotalProductCost) AS Marza
FROM fact_sales f
JOIN dim_product p
    ON f.ProductKey = p.ProductKey
GROUP BY
    p.ProductName,
    p.Category,
    p.SubCategory
ORDER BY
    WartoscSprzedazy DESC;