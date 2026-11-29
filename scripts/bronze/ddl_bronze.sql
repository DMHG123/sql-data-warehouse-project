/*
==============================================================================
DDL Script: Create Bronze Tables
==============================================================================
Script Purpose:
  This script creates tables in the 'bronze' schema, dropping existing tables
  if they already exist.
  Run this scripts to re-define the DDL structure of 'bronze' Tables
==============================================================================
*/

IF OBJECT_ID('bronze.crm_cust_info', 'U') IS NOT NULL
	DROP TABLE bronze.crm_cust_info;
GO
  
CREATE TABLE bronze.crm_cust_info (
	cst_id			INT,
	cst_key			NVARCHAR(50),
	cst_firstname	NVARCHAR(50),
	cst_lastname	NVARCHAR(50),
	cst_marital_status NVARCHAR(50),
	cst_gndr		NVARCHAR(50),
	cst_create_date DATE
);
GO

IF OBJECT_ID('bronze.crm_prd_info','U') IS NOT NULL
	DROP TABLE bronze.crm_prd_info;
CREATE TABLE bronze.crm_prd_info (
	prd_id			INT,
	prd_key			NVARCHAR(50),
	prd_nm			NVARCHAR(50),
	prd_cost		INT,
	prd_line		NVARCHAR(50),
	prd_start_dt	DATETIME,
	prd_end_dt		DATETIME
);
GO

IF OBJECT_ID('bronze.crm_sales_details','U') IS NOT NULL
	DROP TABLE bronze.crm_sales_details;
CREATE TABLE bronze.crm_sales_details (
	sls_ord_num		NVARCHAR(50),
	sls_prd_key		NVARCHAR(50),
	sls_cust_id		INT,
	sls_order_dt	INT,
	sls_ship_dt		INT,
	sls_due_dt		INT,
	sls_sales		INT,
	sls_quantity	INT,
	sls_price		INT,
);
GO

IF OBJECT_ID('bronze.erp_cust_az12', 'U') IS NOT NULL
	DROP TABLE bronze.erp_cust_az12;
CREATE TABLE bronze.erp_cust_az12 (
	cid				NVARCHAR(50),
	bdate			DATE,
	gen				NVARCHAR(50)
);
GO

IF OBJECT_ID('bronze.erp_loc_a101', 'U') IS NOT NULL
	DROP TABLE bronze.erp_loc_a101;
CREATE TABLE bronze.erp_loc_a101 (
	cid				NVARCHAR(50),
	cntry				NVARCHAR(50)
);
GO

IF OBJECT_ID('bronze.erp_px_cat_g1v2', 'U') IS NOT NULL
	DROP TABLE bronze.erp_px_cat_g1v2;
CREATE TABLE bronze.erp_px_cat_g1v2 (
	id				NVARCHAR(50),
	cat				NVARCHAR(50),
	subcat			NVARCHAR(50),
	maintenance		NVARCHAR(50)
);
GO
  
CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @banch_start_time DATETIME, @banch_end_time DATETIME -- Track ETL Duration BANCH 2 (1/4)
	DECLARE @start_time DATETIME, @end_time DATETIME -- Track ETL Duration (1/4)
	BEGIN TRY
		PRINT '================================================='
		PRINT 'Loading Bronze Layer'
		PRINT '================================================='

		PRINT '-------------------------------------------------'
		PRINT 'Loading CRM Tables'
		PRINT '-------------------------------------------------'

		SET @banch_start_time = GETDATE(); -- Track ETL Duration BANCH 2 (1/4)
		SET @start_time = GETDATE(); -- Track ETL Duration (2/4--tabla01)

		PRINT '>> Truncanting Table: bronze.crm_cust_info'
		TRUNCATE TABLE bronze.crm_cust_info

		PRINT '>> Inserting Data: bronze.crm_cust_info'
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Users\DAVID\Downloads\SQL\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE(); -- Track ETL Duration (3/4--tabla01)
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second,@start_time, @end_time) AS NVARCHAR) + 'seconds';-- Track ETL Duration (4/4--tabla01)
		PRINT '>> ----------------------------';

		--=======================================
		SET @start_time = GETDATE(); -- Track ETL Duration (2/4--tabla02)
		PRINT '>> Truncanting Table: bronze.crm_prd_info'
		TRUNCATE TABLE bronze.crm_prd_info

		PRINT '>> Inserting Data: bronze.crm_cust_info'
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Users\DAVID\Downloads\SQL\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE(); -- Track ETL Duration (3/4--tabla02)
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second,@start_time, @end_time) AS NVARCHAR) + 'seconds';-- Track ETL Duration (4/4--tabla02)
		PRINT '>> ----------------------------';

		--=======================================
		SET @start_time = GETDATE(); -- Track ETL Duration (2/4--tabla03)
		PRINT '>> Truncanting Table: bronze.crm_sales_details'
		TRUNCATE TABLE bronze.crm_sales_details
	
		PRINT '>> Inserting Data: bronze.crm_sales_details'
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Users\DAVID\Downloads\SQL\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE(); -- Track ETL Duration (3/4--tabla03)
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second,@start_time, @end_time) AS NVARCHAR) + 'seconds';-- Track ETL Duration (4/4--tabla03)
		PRINT '>> ----------------------------';


		PRINT '-------------------------------------------------'
		PRINT 'Loading ERP Tables'
		PRINT '-------------------------------------------------'
		--=======================================
		SET @start_time = GETDATE(); -- Track ETL Duration (2/4--tabla04)
		PRINT '>> Truncanting Table: bronze.erp_loc_a101'
		TRUNCATE TABLE bronze.erp_loc_a101

		PRINT '>> Inserting Data: bronze.erp_loc_a101'
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\DAVID\Downloads\SQL\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE(); -- Track ETL Duration (3/4--tabla04)
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second,@start_time, @end_time) AS NVARCHAR) + 'seconds';-- Track ETL Duration (4/4--tabla04)
		PRINT '>> ----------------------------';

		--=======================================
		SET @start_time = GETDATE(); -- Track ETL Duration (2/4--tabla05)
		PRINT '>> Truncanting Table: bronze.erp_loc_a101'
		TRUNCATE TABLE bronze.erp_loc_a101

		PRINT '>> Inserting Data: bronze.erp_loc_a101'
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\DAVID\Downloads\SQL\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE(); -- Track ETL Duration (3/4--tabla05)
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second,@start_time, @end_time) AS NVARCHAR) + 'seconds';-- Track ETL Duration (4/4--tabla05)
		PRINT '>> ----------------------------';

		--=======================================
		SET @start_time = GETDATE(); -- Track ETL Duration (2/4--tabla06)
		PRINT '>> Truncanting Table: bronze.erp_px_cat_g1v2'
		TRUNCATE TABLE bronze.erp_px_cat_g1v2

		PRINT '>> Inserting Data: bronze.erp_px_cat_g1v2'
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\DAVID\Downloads\SQL\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE(); -- Track ETL Duration (3/4--tabla06)
		PRINT '>> Load Duration: ' + CAST(DATEDIFF(second,@start_time, @end_time) AS NVARCHAR) + 'seconds';-- Track ETL Duration (4/4--tabla06)
		PRINT '>> ----------------------------';
	
	SET @banch_start_time = GETDATE(); -- Track ETL Duration BANCH 1 (3/4)
	PRINT '====================================================='
	PRINT 'Loading Bronze Layer is Completed';
	PRINT '		- Total Load Duration: ' + CAST(DATEDIFF(second,@banch_start_time, @banch_end_time) AS NVARCHAR) + 'seconds';-- Track ETL Duration (4/4 - table n)
	PRINT '====================================================='

	END TRY
	BEGIN CATCH
		PRINT '================================'
		PRINT 'ERROR OCURRED DURING LOADING BRONZE LAYER'
		PRINT 'Error Message' + ERROR_MESSAGE();
		PRINT 'Error Message' + CAST (ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error Message' + CAST (ERROR_STATE() AS NVARCHAR);
		PRINT '================================'

	END CATCH
END
