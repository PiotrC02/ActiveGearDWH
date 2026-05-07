SELECT
    SUM(CASE WHEN p.ProductKey IS NULL THEN 1 ELSE 0 END) AS BrakPowiazaniaZProduktem,
    SUM(CASE WHEN c.CustomerKey IS NULL THEN 1 ELSE 0 END) AS BrakPowiazaniaZKlientem,
    SUM(CASE WHEN t.SalesTerritoryKey IS NULL THEN 1 ELSE 0 END) AS BrakPowiazaniaZRegionem,
    SUM(CASE WHEN d.FullDate IS NULL THEN 1 ELSE 0 END) AS BrakPowiazaniaZData
FROM fact_sales f
LEFT JOIN dim_product p
    ON f.ProductKey = p.ProductKey
LEFT JOIN dim_customer c
    ON f.CustomerKey = c.CustomerKey
LEFT JOIN dim_territory t
    ON f.SalesTerritoryKey = t.SalesTerritoryKey
LEFT JOIN dim_date d
    ON f.OrderDate = d.FullDate;