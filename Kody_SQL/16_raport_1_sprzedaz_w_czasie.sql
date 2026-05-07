SELECT
    YEAR(OrderDate) AS Rok,
    MONTH(OrderDate) AS Miesiac,
    SUM(OrderQuantity) AS LiczbaSprzedanychSztuk,
    SUM(SalesAmount) AS WartoscSprzedazy,
    SUM(TotalProductCost) AS KosztProduktow,
    SUM(SalesAmount - TotalProductCost) AS Marza
FROM fact_sales
GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate)
ORDER BY
    Rok,
    Miesiac;
