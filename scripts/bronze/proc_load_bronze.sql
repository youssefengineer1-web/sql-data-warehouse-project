/*
===============================================================================
  Bronze Layer Load
===============================================================================
  Purpose:
    Refresh the Bronze tables from their source CSV exports. Bronze preserves
    source values as-is and acts as the landing area before Silver transformations.

  Load behavior:
    Each table is fully replaced so this script reflects the current source files
    without retaining rows from earlier loads.
===============================================================================
*/

USE DataWareHouse;
GO

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
    BEGIN TRY
        SET NOCOUNT ON;

        DECLARE @row_count BIGINT;
        DECLARE @start_time DATETIME2;
        DECLARE @batch_start_time DATETIME2;

        SET @batch_start_time = GETDATE();

        PRINT '================================================';
        PRINT 'Loading Bronze Layer';
        PRINT '================================================';
        PRINT 'Source: CRM and ERP CSV exports';
        PRINT '';
        PRINT '------------------------------------------------';
        PRINT 'Loading CRM Tables';
        PRINT '------------------------------------------------';

        /* ------------------------------------------------
        CRM Customer Data
        ------------------------------------------------ */

        PRINT '>> Loading Table: bronze.crm_cust_info';
        SET @start_time = GETDATE();
        TRUNCATE TABLE bronze.crm_cust_info;

        BULK INSERT bronze.crm_cust_info
        FROM 'D:\Programming\sql-data-warehouse-project\01_datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        PRINT '   [OK] Load completed';
        SELECT @row_count = COUNT(*) FROM bronze.crm_cust_info;
        PRINT '   Row Count: ' + CAST(@row_count AS VARCHAR(20));
        PRINT '   Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, GETDATE()) AS VARCHAR(20)) + ' seconds';
        PRINT '>> -------------';

        /* ------------------------------------------------
        CRM Product Data
        ------------------------------------------------ */

        PRINT '>> Loading Table: bronze.crm_prd_info';
        TRUNCATE TABLE bronze.crm_prd_info;
        SET @start_time = GETDATE();

        BULK INSERT bronze.crm_prd_info
        FROM 'D:\Programming\sql-data-warehouse-project\01_datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        PRINT '   [OK] Load completed';
        SELECT @row_count = COUNT(*) FROM bronze.crm_prd_info;
        PRINT '   Row Count: ' + CAST(@row_count AS VARCHAR(20));
        PRINT '   Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, GETDATE()) AS VARCHAR(20)) + ' seconds';
        PRINT '>> -------------';

        /* ------------------------------------------------
        CRM Sales Data
        ------------------------------------------------ */

        PRINT '>> Loading Table: bronze.crm_sales_details';
        TRUNCATE TABLE bronze.crm_sales_details;
        SET @start_time = GETDATE();

        BULK INSERT bronze.crm_sales_details
        FROM 'D:\Programming\sql-data-warehouse-project\01_datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        PRINT '   [OK] Load completed';
        SELECT @row_count = COUNT(*) FROM bronze.crm_sales_details;
        PRINT '   Row Count: ' + CAST(@row_count AS VARCHAR(20));
        PRINT '   Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, GETDATE()) AS VARCHAR(20)) + ' seconds';
        PRINT '>> -------------';
        PRINT '';
        PRINT '------------------------------------------------';
        PRINT 'Loading ERP Tables';
        PRINT '------------------------------------------------';

        /* ------------------------------------------------
        ERP Customer Data
        ------------------------------------------------ */

        PRINT '>> Loading Table: bronze.erp_cust_az12';
        TRUNCATE TABLE bronze.erp_cust_az12;
        SET @start_time = GETDATE();

        BULK INSERT bronze.erp_cust_az12
        FROM 'D:\Programming\sql-data-warehouse-project\01_datasets\source_erp\CUST_AZ12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        PRINT '   [OK] Load completed';
        SELECT @row_count = COUNT(*) FROM bronze.erp_cust_az12;
        PRINT '   Row Count: ' + CAST(@row_count AS VARCHAR(20));
        PRINT '   Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, GETDATE()) AS VARCHAR(20)) + ' seconds';
        PRINT '>> -------------';

        /* ------------------------------------------------
        ERP Location Data
        ------------------------------------------------ */

        PRINT '>> Loading Table: bronze.erp_loc_a101';
        SET @start_time = GETDATE();

        TRUNCATE TABLE bronze.erp_loc_a101;

        BULK INSERT bronze.erp_loc_a101
        FROM 'D:\Programming\sql-data-warehouse-project\01_datasets\source_erp\LOC_A101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        PRINT '   [OK] Load completed';
        SELECT @row_count = COUNT(*) FROM bronze.erp_loc_a101;
        PRINT '   Row Count: ' + CAST(@row_count AS VARCHAR(20));
        PRINT '   Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, GETDATE()) AS VARCHAR(20)) + ' seconds';
        PRINT '>> -------------';

        /* ------------------------------------------------
        ERP Product Category Data
        ------------------------------------------------ */

        PRINT '>> Loading Table: bronze.erp_px_cat_g1v2';
        TRUNCATE TABLE bronze.erp_px_cat_g1v2;
        SET @start_time = GETDATE();

        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'D:\Programming\sql-data-warehouse-project\01_datasets\source_erp\PX_CAT_G1V2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        PRINT '   [OK] Load completed';
        SELECT @row_count = COUNT(*) FROM bronze.erp_px_cat_g1v2;
        PRINT '   Row Count: ' + CAST(@row_count AS VARCHAR(20));
        PRINT '   Load Duration: ' + CAST(DATEDIFF(SECOND, @start_time, GETDATE()) AS VARCHAR(20)) + ' seconds';
        PRINT '>> -------------';

        PRINT '';
        PRINT '================================================';
        PRINT 'Loading Bronze Layer Completed';
        PRINT '   Total Load Duration: ' +
              CAST(DATEDIFF(SECOND, @batch_start_time, GETDATE()) AS VARCHAR(20)) + ' seconds';
        PRINT '================================================';
    END TRY
    BEGIN CATCH
        PRINT '================================================';
        PRINT 'Error Occurred During Bronze Layer Load';
        PRINT '================================================';
        PRINT 'Error Message: ' + ERROR_MESSAGE();
        PRINT 'Error Number: ' + CAST(ERROR_NUMBER() AS VARCHAR(20));
        PRINT 'Error State: ' + CAST(ERROR_STATE() AS VARCHAR(20));
        PRINT '================================================';
    END CATCH
END;
GO

EXEC bronze.load_bronze;
