SELECT 'dim_product' AS Tabela, COUNT(*) AS LiczbaRekordow
FROM dim_product
UNION ALL
SELECT 'dim_customer', COUNT(*)
FROM dim_customer
UNION ALL
SELECT 'dim_territory', COUNT(*)
FROM dim_territory
UNION ALL
SELECT 'dim_date', COUNT(*)
FROM dim_date
UNION ALL
SELECT 'fact_sales', COUNT(*)
FROM fact_sales;