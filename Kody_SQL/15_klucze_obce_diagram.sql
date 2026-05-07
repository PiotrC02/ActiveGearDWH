ALTER TABLE dim_product
ADD CONSTRAINT PK_dim_product PRIMARY KEY (ProductKey);
GO

ALTER TABLE dim_customer
ADD CONSTRAINT PK_dim_customer PRIMARY KEY (CustomerKey);
GO

ALTER TABLE dim_territory
ADD CONSTRAINT PK_dim_territory PRIMARY KEY (SalesTerritoryKey);
GO

DELETE FROM dim_date
WHERE FullDate IS NULL;
GO

ALTER TABLE dim_date
ALTER COLUMN FullDate date NOT NULL;
GO

ALTER TABLE dim_date
ADD CONSTRAINT PK_dim_date PRIMARY KEY (FullDate);
GO

ALTER TABLE fact_sales
ADD CONSTRAINT FK_fact_sales_dim_product
FOREIGN KEY (ProductKey) REFERENCES dim_product(ProductKey);
GO

ALTER TABLE fact_sales
ADD CONSTRAINT FK_fact_sales_dim_customer
FOREIGN KEY (CustomerKey) REFERENCES dim_customer(CustomerKey);
GO

ALTER TABLE fact_sales
ADD CONSTRAINT FK_fact_sales_dim_territory
FOREIGN KEY (SalesTerritoryKey) REFERENCES dim_territory(SalesTerritoryKey);
GO

ALTER TABLE fact_sales
ADD CONSTRAINT FK_fact_sales_dim_date
FOREIGN KEY (OrderDate) REFERENCES dim_date(FullDate);
GO