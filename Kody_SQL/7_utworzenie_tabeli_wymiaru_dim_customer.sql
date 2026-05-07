SELECT DISTINCT
    CustomerKey,
    FirstName,
    LastName,
    FullName,
    BirthDate,
    MaritalStatus,
    Gender,
    YearlyIncome,
    TotalChildren,
    NumberChildrenAtHome,
    Education,
    Occupation,
    HouseOwnerFlag,
    NumberCarsOwned,
    CommuteDistance,
    CustomerCity,
    CustomerStateCode,
    CustomerState,
    CustomerCountry,
    DateFirstPurchase
INTO dim_customer
FROM staging_customers;

--SELECT TOP 10 * FROM dim_customer;