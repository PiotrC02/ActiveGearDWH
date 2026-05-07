SELECT DISTINCT
    ProductKey,
    ProductName,
    SubCategory,
    Category,
    StandardCost,
    Color,
    ListPrice,
    DaysToManufacture,
    ProductLine,
    ModelName,
    StartDate
INTO dim_product
FROM staging_products;

--SELECT TOP 10 * FROM dim_product;