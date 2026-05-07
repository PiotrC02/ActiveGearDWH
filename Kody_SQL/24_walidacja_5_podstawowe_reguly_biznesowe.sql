SELECT
    SUM(CASE WHEN OrderQuantity <= 0 THEN 1 ELSE 0 END) AS NiepoprawnaIlosc,
    SUM(CASE WHEN UnitPrice < 0 THEN 1 ELSE 0 END) AS UjemnaCenaJednostkowa,
    SUM(CASE WHEN TotalProductCost < 0 THEN 1 ELSE 0 END) AS UjemnyKosztProduktu,
    SUM(CASE WHEN SalesAmount < 0 THEN 1 ELSE 0 END) AS UjemnaWartoscSprzedazy,
    SUM(CASE WHEN TaxAmt < 0 THEN 1 ELSE 0 END) AS UjemnyPodatek,
    SUM(CASE WHEN ShipDate < OrderDate THEN 1 ELSE 0 END) AS WysylkaPrzedZamowieniem
FROM fact_sales;