EXEC sp_rename 'customer', 'staging_customers';
EXEC sp_rename 'product', 'staging_products';
EXEC sp_rename 'sales', 'staging_sales';
EXEC sp_rename 'territories', 'staging_territories';