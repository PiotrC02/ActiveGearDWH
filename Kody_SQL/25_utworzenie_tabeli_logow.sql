CREATE TABLE etl_log (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    ProcessName NVARCHAR(100),
    LogTime DATETIME,
    TableName NVARCHAR(100),
    RowsCount INT,
    Status NVARCHAR(50),
    Description NVARCHAR(500)
);

--SELECT * FROM etl_log;