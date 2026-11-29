/*  
======================================================================================
Store Procedure: Load Bronze Layer (Source - > Bronze)
======================================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
    - Truncates the bronze table before loading data.
    - Uses the 'BULK INSERT' command to load data from csv Files to bronze tables.

Parameters:
    None.
  This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;
======================================================================================
*/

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
