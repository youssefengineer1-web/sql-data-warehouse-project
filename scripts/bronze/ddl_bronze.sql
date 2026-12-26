/*
===============================================================================
  Bronze Layer DDL
===============================================================================
  Purpose:
    Create landing tables that preserve source-system data with minimal
    transformation so it can be traced back to the original CRM and ERP exports.

  Warning:
    Existing bronze tables are recreated and their data is removed.
===============================================================================
*/

/* ------------------------------------------------
   CRM Source Tables
   ------------------------------------------------ */

IF OBJECT_ID('bronze.crm_cust_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_cust_info;
GO

CREATE TABLE bronze.crm_cust_info (
    cst_id              INT,
    cst_key             NVARCHAR(50),
    cst_first_name      NVARCHAR(50),
    cst_last_name       NVARCHAR(50),
    cst_material_status VARCHAR(1),
    cst_gndr            VARCHAR(1),
    cst_created_date    DATE
);
GO

IF OBJECT_ID('bronze.crm_prd_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_prd_info;
GO

CREATE TABLE bronze.crm_prd_info (
    prd_id      INT,
    prd_key     NVARCHAR(50),
    prd_nm      NVARCHAR(100),
    prd_cost    DECIMAL(10,2),
    prd_line    VARCHAR(10),
    prd_start_dt DATE,
    prd_end_dt  DATE
);
GO

IF OBJECT_ID('bronze.crm_sales_details', 'U') IS NOT NULL
    DROP TABLE bronze.crm_sales_details;
GO

CREATE TABLE bronze.crm_sales_details (
    sls_ord_num   NVARCHAR(50),
    sls_prd_key   NVARCHAR(50),
    sls_cust_id   INT,
    sls_order_dt  INT,
    sls_ship_dt   INT,
    sls_due_dt    INT,
    sls_sales     DECIMAL(10,2),
    sls_quantity  INT,
    sls_price     DECIMAL(10,2)
);
GO

/* ------------------------------------------------
   ERP Source Tables
   ------------------------------------------------ */

IF OBJECT_ID('bronze.erp_cust_az12', 'U') IS NOT NULL
    DROP TABLE bronze.erp_cust_az12;
GO

CREATE TABLE bronze.erp_cust_az12 (
    CID    NVARCHAR(50),
    BDATE  DATE,
    GEN    VARCHAR(10)
);
GO

IF OBJECT_ID('bronze.erp_loc_a101', 'U') IS NOT NULL
    DROP TABLE bronze.erp_loc_a101;
GO

CREATE TABLE bronze.erp_loc_a101 (
    CID    NVARCHAR(50),
    CNTRY  NVARCHAR(50)
);
GO

IF OBJECT_ID('bronze.erp_px_cat_g1v2', 'U') IS NOT NULL
    DROP TABLE bronze.erp_px_cat_g1v2;
GO

CREATE TABLE bronze.erp_px_cat_g1v2 (
    ID           NVARCHAR(50),
    CAT          NVARCHAR(50),
    SUBCAT       NVARCHAR(50),
    MAINTENANCE  VARCHAR(3)
);
GO
