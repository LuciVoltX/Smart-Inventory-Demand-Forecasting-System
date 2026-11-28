-- Smart Inventory & Demand Forecasting System
-- Initial Database Schema (Microsoft SQL Server / T-SQL)

IF OBJECT_ID(N'dbo.products', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.products (
        id INT IDENTITY(1,1) PRIMARY KEY,
        sku NVARCHAR(64) NOT NULL UNIQUE,
        name NVARCHAR(255) NOT NULL,
        category NVARCHAR(100) NOT NULL,
        unit_price DECIMAL(10, 2) NOT NULL,
        current_stock INT NOT NULL DEFAULT 0,
        reorder_level INT NOT NULL DEFAULT 10,
        created_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
        updated_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME()
    );
END;
GO

IF OBJECT_ID(N'dbo.sales_history', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.sales_history (
        id INT IDENTITY(1,1) PRIMARY KEY,
        product_id INT NOT NULL,
        sale_date DATE NOT NULL,
        quantity_sold INT NOT NULL,
        revenue DECIMAL(12, 2) NOT NULL,
        CONSTRAINT fk_sales_product FOREIGN KEY (product_id)
            REFERENCES dbo.products(id) ON DELETE CASCADE
    );
END;
GO

IF OBJECT_ID(N'dbo.demand_forecasts', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.demand_forecasts (
        id INT IDENTITY(1,1) PRIMARY KEY,
        product_id INT NOT NULL,
        forecast_date DATE NOT NULL,
        predicted_quantity FLOAT NOT NULL,
        model_version NVARCHAR(64) NOT NULL,
        created_at DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT fk_forecasts_product FOREIGN KEY (product_id)
            REFERENCES dbo.products(id) ON DELETE CASCADE
    );
END;
GO
